// Owns the catalogue file: installs the bundled development seed on first run,
// re-fetches on request, and answers price age and staleness per chain.
// A remote manifest URL (none in this build) would download, verify by sha256
// and swap atomically; the seed path keeps the same shape.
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
    private(set) var lastError: String?

    let directory: URL
    let seedURL: URL?
    let remoteManifestURL: URL?
    /// Per-chain fetch time overrides for fixture scenarios; a nil value means no prices.
    var fetchOverrides: [String: Date?] = [:]
    /// The clock, replaceable in tests.
    var now: () -> Date = { .now }

    var fileURL: URL { directory.appendingPathComponent("catalogue.sqlite") }

    init(directory: URL, seedURL: URL?, remoteManifestURL: URL? = nil) {
        self.directory = directory
        self.seedURL = seedURL
        self.remoteManifestURL = remoteManifestURL
    }

    /// Opens the installed catalogue, or installs the seed when none is there.
    func load(installSeedIfMissing: Bool = true) {
        if FileManager.default.fileExists(atPath: fileURL.path) {
            open()
        } else if installSeedIfMissing {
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

    /// "Fetch now": downloads from the remote manifest when configured, else rebuilds from the seed with today's fetch time.
    func fetchNow() async {
        guard !isFetching else { return }
        isFetching = true
        defer { isFetching = false }
        if let remoteManifestURL {
            await download(from: remoteManifestURL)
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

    private func open() {
        do {
            let db = try CatalogueDatabase(path: fileURL.path, readOnly: true)
            guard let info = try db.info(), info.schemaVersion <= CatalogueDatabase.schemaVersion else {
                state = .failed("The catalogue on this device is newer than this app can read.")
                return
            }
            database = db
            chains = try db.chains()
            state = .ready(info)
            lastError = nil
        } catch {
            state = .failed("\(error)")
            lastError = "\(error)"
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
        } catch {
            state = .failed("\(error)")
            lastError = "\(error)"
        }
    }

    /// Downloads manifest and catalogue, verifies the sha256 and swaps the file in.
    private func download(from manifestURL: URL) async {
        struct RemoteManifest: Decodable { var sha256: String; var catalogue_url: String; var min_reader_schema: Int }
        do {
            let (manifestData, _) = try await URLSession.shared.data(from: manifestURL)
            let manifest = try JSONDecoder().decode(RemoteManifest.self, from: manifestData)
            guard manifest.min_reader_schema <= CatalogueDatabase.schemaVersion else {
                lastError = "This version of Loont is too old for the newest prices."
                return
            }
            guard let url = URL(string: manifest.catalogue_url, relativeTo: manifestURL) else { return }
            let (file, _) = try await URLSession.shared.download(from: url)
            let digest = SHA256.hash(data: try Data(contentsOf: file)).map { String(format: "%02x", $0) }.joined()
            guard digest == manifest.sha256.lowercased() else {
                lastError = "The downloaded prices did not match their checksum and were not used."
                return
            }
            database = nil
            try swap(file)
            open()
        } catch {
            lastError = "\(error)"
        }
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
