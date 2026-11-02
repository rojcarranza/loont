// Owns the catalogue file and answers price age and staleness per chain. A
// build with a storage address and key (CatalogueRemote) downloads the daily
// file: it reads the manifest, refuses a newer format, checks the gzip and the
// unpacked file by size and sha256, and swaps the file in atomically, keeping
// the last one on any failure (TECH-SPEC section 8). A build without them
// installs the bundled development seed and rebuilds it on "Fetch now".
import CryptoKit
import Foundation
import LoontDecision
import Observation

@Observable
final class CatalogueManager {
    enum State: Equatable {
        /// No catalogue on the device yet: "No prices yet · Fetch now".
        case missing
        case ready(CatalogueInfo)
        case failed(String)
    }

    private(set) var state: State = .missing
    private(set) var database: CatalogueDatabase?
    private(set) var chains: [Chain] = []
    private(set) var isFetching = false
    /// Why the last download was not used, in words for the shopper; nil after a good fetch.
    private(set) var lastError: String?

    let directory: URL
    let seedURL: URL?
    let remote: CatalogueRemote?
    let session: URLSession
    /// Per-chain fetch time overrides for fixture scenarios; a nil value means no prices.
    var fetchOverrides: [String: Date?] = [:]
    /// The clock, replaceable in tests.
    var now: () -> Date = { .now }

    var fileURL: URL { directory.appendingPathComponent("catalogue.sqlite") }

    init(directory: URL, seedURL: URL?, remote: CatalogueRemote? = nil, session: URLSession = .shared) {
        self.directory = directory
        self.seedURL = seedURL
        self.remote = remote
        self.session = session
    }

    /// Opens the installed catalogue, or installs the seed when none is there and the build downloads nothing.
    /// A file this app cannot read, such as one in the earlier format, is removed first.
    func load(installSeedIfMissing: Bool = true) {
        if FileManager.default.fileExists(atPath: fileURL.path) {
            if open() { return }
            removeInstalled()
        }
        if installSeedIfMissing, remote == nil {
            installSeed()
        } else {
            state = .missing
        }
    }

    func removeInstalled() {
        database = nil
        chains = []
        try? FileManager.default.removeItem(at: fileURL)
        state = .missing
    }

    /// "Fetch now", and the check on launch: downloads when the build has a storage address, else rebuilds from the seed with today's fetch time.
    func fetchNow() async {
        guard !isFetching else { return }
        isFetching = true
        defer { isFetching = false }
        if let remote {
            await download(from: remote)
        } else {
            try? await Task.sleep(for: .milliseconds(400))
            installSeed()
        }
    }

    // MARK: Questions the screens ask

    func chain(_ id: String) -> Chain? { chains.first { $0.id == id } }

    func status(of chain: Chain) -> ChainStatus {
        CatalogueRules.status(fetchedAt: chain.fetchedAt, now: now())
    }

    var freshChains: [Chain] { chains.filter { status(of: $0) == .fresh } }
    var staleChains: [Chain] { chains.filter { status(of: $0) == .stale } }
    var noDataChains: [Chain] { chains.filter { status(of: $0) == .noData } }

    /// The newest fetch among fresh chains: "Prices from today 06:10".
    var priceDate: Date? {
        freshChains.compactMap(\.fetchedAt).max() ?? chains.compactMap(\.fetchedAt).max()
    }

    var hasPrices: Bool {
        if case .ready = state { return !chains.isEmpty }
        return false
    }

    // MARK: Install

    @discardableResult
    private func open() -> Bool {
        do {
            let db = try CatalogueDatabase(path: fileURL.path, readOnly: true)
            guard let info = try db.info(), info.schemaVersion == CatalogueDatabase.schemaVersion else {
                state = .failed("The catalogue on this device is in a format this app cannot read.")
                return false
            }
            database = db
            chains = try db.chains()
            state = .ready(info)
            return true
        } catch {
            state = .failed("\(error)")
            return false
        }
    }

    private func installSeed() {
        guard let seedURL else {
            state = .missing
            return
        }
        do {
            try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
            let seed = try SeedCatalogue.load(from: seedURL)
            let temporary = directory.appendingPathComponent("catalogue-\(UUID().uuidString).sqlite")
            try seed.write(to: temporary, now: now(), fetchedAt: fetchOverrides)
            database = nil
            try swap(temporary)
            open()
            lastError = nil
        } catch {
            state = .failed("\(error)")
            lastError = "\(error)"
        }
    }

    /// manifest.json beside the file (loont-backend contract/manifest.schema.json).
    private struct RemoteManifest: Decodable {
        var minReaderSchema: Int
        var catalogueVersion: String
        var catalogueURL: String
        var sizeBytes: Int
        var sha256: String
        var gzipBytes: Int
        var gzipSHA256: String

        enum CodingKeys: String, CodingKey {
            case sha256
            case minReaderSchema = "min_reader_schema"
            case catalogueVersion = "catalogue_version"
            case catalogueURL = "catalogue_url"
            case sizeBytes = "size_bytes"
            case gzipBytes = "gzip_bytes"
            case gzipSHA256 = "gzip_sha256"
        }
    }

    private enum Refusal: Error {
        case unreachable
        case notServed
        case tooNew
        case mismatch
        case unreadable

        var message: String {
            switch self {
            case .unreachable: String(localized: "Loont could not reach the price storage. It keeps the prices it has.")
            case .notServed: String(localized: "The price storage did not hand over the prices. This build's storage key may be wrong.")
            case .tooNew: String(localized: "This version of Loont is too old for the newest prices. It keeps the prices it has.")
            case .mismatch: String(localized: "The downloaded prices did not match their checksum and were not used.")
            case .unreadable: String(localized: "The downloaded prices could not be opened and were not used.")
            }
        }
    }

    private func download(from remote: CatalogueRemote) async {
        do {
            let manifest = try JSONDecoder().decode(RemoteManifest.self, from: try await fetch(remote.manifestURL, with: remote))
            guard manifest.minReaderSchema <= CatalogueDatabase.schemaVersion else { throw Refusal.tooNew }
            if case .ready(let info) = state, info.version == manifest.catalogueVersion {
                lastError = nil
                return
            }
            guard let url = URL(string: manifest.catalogueURL, relativeTo: remote.manifestURL) else { throw Refusal.unreadable }
            let packed = try await fetch(url, with: remote)
            guard packed.count == manifest.gzipBytes, CatalogueManager.sha256(packed) == manifest.gzipSHA256.lowercased() else { throw Refusal.mismatch }
            guard let file = try? Gzip.unpack(packed) else { throw Refusal.mismatch }
            guard file.count == manifest.sizeBytes, CatalogueManager.sha256(file) == manifest.sha256.lowercased() else { throw Refusal.mismatch }

            try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
            let temporary = directory.appendingPathComponent("catalogue-\(UUID().uuidString).sqlite")
            try file.write(to: temporary)
            guard CatalogueManager.readable(temporary) else {
                try? FileManager.default.removeItem(at: temporary)
                throw Refusal.unreadable
            }
            database = nil
            try swap(temporary)
            open()
            lastError = nil
        } catch let refusal as Refusal {
            lastError = refusal.message
        } catch is DecodingError {
            lastError = Refusal.unreadable.message
        } catch {
            lastError = Refusal.unreachable.message
        }
    }

    /// The storage answers "not found" without the key, so anything but 200 means no prices.
    private func fetch(_ url: URL, with remote: CatalogueRemote) async throws -> Data {
        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(for: remote.request(url))
        } catch {
            throw Refusal.unreachable
        }
        guard (response as? HTTPURLResponse)?.statusCode == 200 else { throw Refusal.notServed }
        return data
    }

    /// Opens a new file before it replaces the old one, so a file this app cannot read is never swapped in.
    private static func readable(_ url: URL) -> Bool {
        guard let db = try? CatalogueDatabase(path: url.path, readOnly: true), let info = try? db.info() else { return false }
        return info.schemaVersion == CatalogueDatabase.schemaVersion && (try? db.chains())?.isEmpty == false
    }

    private static func sha256(_ data: Data) -> String {
        SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
    }

    private func swap(_ newFile: URL) throws {
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        if FileManager.default.fileExists(atPath: fileURL.path) {
            _ = try FileManager.default.replaceItemAt(fileURL, withItemAt: newFile)
        } else {
            try FileManager.default.moveItem(at: newFile, to: fileURL)
        }
        var values = URLResourceValues()
        values.isExcludedFromBackup = true
        var url = fileURL
        try? url.setResourceValues(values)
    }
}
