// The app against loont-backend's contract at the version it takes the engine
// from (TECH-SPEC section 11, "Contract" and "App download"): the reader opens
// the file the pipeline wrote into contract/sample/, the seed writer makes the
// same tables as contract/schema.sql, and the download runs every check on the
// sample's real manifest and gzip, served the way the storage Worker serves it.
import Foundation
import LoontDecision
import XCTest
@testable import Loont

/// loont-backend's contract/ as Xcode checked it out for this build; a build phase copies it into this bundle.
enum BackendContract {
    static func directory(file: StaticString = #filePath, line: UInt = #line) throws -> URL {
        try XCTUnwrap(Bundle(for: ContractTests.self).url(forResource: "BackendContract", withExtension: nil), "the build did not copy loont-backend's contract into the test bundle", file: file, line: line)
    }

    struct Manifest: Decodable {
        struct ChainEntry: Decodable {
            var fetchedAt: String?
            var status: String
            enum CodingKeys: String, CodingKey { case status, fetchedAt = "fetched_at" }
        }
        var catalogueVersion: String
        var catalogueURL: String
        var chains: [String: ChainEntry]
        enum CodingKeys: String, CodingKey { case chains, catalogueVersion = "catalogue_version", catalogueURL = "catalogue_url" }
    }

    static func manifest() throws -> (Manifest, Data) {
        let data = try Data(contentsOf: try directory().appendingPathComponent("sample/manifest.json"))
        return (try JSONDecoder().decode(Manifest.self, from: data), data)
    }

    /// Tables, indexes and every column's declaration, to compare two files' shapes.
    static func shape(of path: String) throws -> [String] {
        let db = try CatalogueDatabase(path: path, readOnly: true)
        let objects = try db.query("SELECT type, name FROM sqlite_master WHERE name NOT LIKE 'sqlite_%' ORDER BY type, name") { ($0.text(0) ?? "", $0.text(1) ?? "") }
        var shape = objects.map { "\($0.0) \($0.1)" }
        for (type, name) in objects where type == "table" {
            shape += try db.query("SELECT name, type, \"notnull\", dflt_value, pk FROM pragma_table_info(?)", [.text(name)]) { row in
                "\(name).\(row.text(0) ?? "") \(row.text(1) ?? "") notnull=\(row.int(2) ?? 0) default=\(row.text(3) ?? "-") pk=\(row.int(4) ?? 0)"
            }
        }
        return shape
    }
}

/// Stands in for the storage Worker: "not found" without `Authorization: Bearer <key>`, else the files under its path.
final class StubStorage: URLProtocol {
    nonisolated(unsafe) static var key = ""
    nonisolated(unsafe) static var files: [String: Data] = [:]
    nonisolated(unsafe) static var offline = false
    nonisolated(unsafe) static var requests: [URLRequest] = []

    static func reset() {
        key = ""
        files = [:]
        offline = false
        requests = []
    }

    static func session() -> URLSession {
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [StubStorage.self]
        return URLSession(configuration: configuration)
    }

    override class func canInit(with request: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }
    override func stopLoading() {}

    override func startLoading() {
        StubStorage.requests.append(request)
        guard let url = request.url else { return }
        if StubStorage.offline {
            client?.urlProtocol(self, didFailWithError: URLError(.notConnectedToInternet))
            return
        }
        let body = request.value(forHTTPHeaderField: "Authorization") == "Bearer \(StubStorage.key)" ? StubStorage.files[url.path] : nil
        let response = HTTPURLResponse(url: url, statusCode: body == nil ? 404 : 200, httpVersion: "HTTP/1.1", headerFields: nil)!
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: body ?? Data("Not found".utf8))
        client?.urlProtocolDidFinishLoading(self)
    }
}

@MainActor
final class ContractTests: XCTestCase {
    // TECH-SPEC section 11, Contract: "the app opens contract/sample/ and reads chains, groups and products".
    func testReaderOpensThePipelinesSampleFile() throws {
        let (manifest, _) = try BackendContract.manifest()
        let db = try CatalogueDatabase(path: try BackendContract.directory().appendingPathComponent("sample/catalogue.sqlite").path, readOnly: true)
        let info = try XCTUnwrap(try db.info())
        XCTAssertEqual(info.schemaVersion, CatalogueDatabase.schemaVersion)
        XCTAssertEqual(info.version, manifest.catalogueVersion)

        let chains = try db.chains()
        XCTAssertEqual(Set(chains.map(\.id)), Set(manifest.chains.keys))
        for chain in chains {
            let entry = try XCTUnwrap(manifest.chains[chain.id])
            XCTAssertFalse(chain.name.isEmpty)
            XCTAssertFalse(chain.aliases.isEmpty, "\(chain.id) has its map names")
            if entry.status == "missing" {
                XCTAssertNil(chain.fetchedAt, "\(chain.id) has no prices")
            } else {
                XCTAssertEqual(chain.fetchedAt, entry.fetchedAt.flatMap(CatalogueDatabase.date), "\(chain.id) carries the source's date")
            }
        }

        let groups = try db.allGroups()
        XCTAssertFalse(groups.isEmpty)
        let products = try db.products(groupIDs: groups.map(\.id))
        XCTAssertFalse(products.isEmpty)
        let groupIDs = Set(groups.map(\.id))
        let rawTiers = try db.query("SELECT DISTINCT tier FROM product", []) { $0.text(0) ?? "" }
        XCTAssertEqual(rawTiers.compactMap(MatchTier.init(rawValue:)).count, rawTiers.count, "every tier in the file is one the engine knows: \(rawTiers)")
        for product in products {
            XCTAssertTrue(groupIDs.contains(product.groupID), "\(product.id) belongs to a shipped group")
            XCTAssertNotNil(chains.first { $0.id == product.chainID }, "\(product.id) belongs to a chain in the file")
            XCTAssertGreaterThan(product.priceCents, 0)
        }
        XCTAssertTrue(products.contains { EuroFormat.unitPrice(cents: $0.priceCents, amount: $0.sizeAmount, unit: $0.sizeUnit) != nil }, "sizes give unit prices")
        let searchable = try XCTUnwrap(groups.first)
        XCTAssertTrue(try db.searchGroups(searchable.hint ?? searchable.name).contains { $0.id == searchable.id }, "a group is found by its Dutch name")
    }

    // TECH-SPEC section 8: the bundled seed is regenerated in format 2, so it makes exactly the contract's tables.
    func testSeedWritesTheContractTables() throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent("LoontContract-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: directory) }

        let contract = directory.appendingPathComponent("contract.sqlite")
        let sql = try String(contentsOf: try BackendContract.directory().appendingPathComponent("schema.sql"), encoding: .utf8)
        try CatalogueDatabase(path: contract.path, readOnly: false).execute(sql)

        let seedURL = try XCTUnwrap(Bundle(for: AppModel.self).url(forResource: "seed", withExtension: "json"))
        let seeded = directory.appendingPathComponent("seed.sqlite")
        try SeedCatalogue.load(from: seedURL).write(to: seeded, now: .now)

        XCTAssertEqual(try BackendContract.shape(of: seeded.path), try BackendContract.shape(of: contract.path))
        XCTAssertEqual(try BackendContract.shape(of: try BackendContract.directory().appendingPathComponent("sample/catalogue.sqlite").path), try BackendContract.shape(of: contract.path), "the pipeline's file has the same tables")
    }
}

@MainActor
final class DownloadTests: XCTestCase {
    private var directory: URL!
    private let manifestURL = URL(string: "https://prices.example.workers.dev/private/manifest.json")!

    override func setUpWithError() throws {
        directory = FileManager.default.temporaryDirectory.appendingPathComponent("LoontDownload-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        StubStorage.reset()
        StubStorage.key = "sample-key"
        try publish()
    }

    override func tearDownWithError() throws {
        StubStorage.reset()
        try? FileManager.default.removeItem(at: directory)
    }

    /// Puts the sample's manifest and gzip on the stand-in storage, the manifest changed by `edit` and the gzip by `gzip`.
    private nonisolated func publish(edit: (inout [String: Any]) -> Void = { _ in }, gzip: (inout Data) -> Void = { _ in }) throws {
        let sample = try BackendContract.directory().appendingPathComponent("sample")
        let (manifest, raw) = try BackendContract.manifest()
        var json = try XCTUnwrap(try JSONSerialization.jsonObject(with: raw) as? [String: Any])
        edit(&json)
        var packed = try Data(contentsOf: sample.appendingPathComponent(manifest.catalogueURL))
        gzip(&packed)
        StubStorage.files = [
            manifestURL.path: try JSONSerialization.data(withJSONObject: json),
            manifestURL.deletingLastPathComponent().appendingPathComponent(manifest.catalogueURL).path: packed,
        ]
    }

    private func makeManager(key: String = "sample-key") -> CatalogueManager {
        let manager = CatalogueManager(directory: directory, seedURL: nil, remote: CatalogueRemote(manifestURL: manifestURL, key: key), session: StubStorage.session())
        manager.load()
        return manager
    }

    private func installedVersion(_ manager: CatalogueManager) -> String? {
        if case .ready(let info) = manager.state { return info.version }
        return nil
    }

    // TECH-SPEC section 8: ask for the manifest, download the gzip, check it, unpack, check again, swap.
    func testDownloadsChecksAndInstallsTheSample() async throws {
        let (sample, _) = try BackendContract.manifest()
        let manager = makeManager()
        XCTAssertEqual(manager.state, .missing, "a build that downloads does not install the made-up seed")
        await manager.fetchNow()
        XCTAssertNil(manager.lastError)
        XCTAssertEqual(installedVersion(manager), sample.catalogueVersion)
        XCTAssertEqual(Set(manager.chains.map(\.id)), Set(sample.chains.keys))
        let unpacked = try Data(contentsOf: try BackendContract.directory().appendingPathComponent("sample/catalogue.sqlite"))
        XCTAssertEqual(try Data(contentsOf: manager.fileURL), unpacked, "the installed file is the pipeline's file byte for byte")
        XCTAssertEqual(StubStorage.requests.compactMap { $0.url?.lastPathComponent }, ["manifest.json", sample.catalogueURL])
        XCTAssertTrue(StubStorage.requests.allSatisfy { $0.value(forHTTPHeaderField: "Authorization") == "Bearer sample-key" }, "every request carries the key")

        // The same version again: only the manifest is read.
        StubStorage.requests = []
        await manager.fetchNow()
        XCTAssertEqual(StubStorage.requests.compactMap { $0.url?.lastPathComponent }, ["manifest.json"])
    }

    // TECH-SPEC section 6: the storage answers "not found" without the key; the app keeps what it has.
    func testWrongKeyGetsNoFile() async throws {
        let manager = makeManager(key: "not-the-key")
        await manager.fetchNow()
        XCTAssertEqual(manager.state, .missing)
        XCTAssertEqual(manager.lastError, "The price storage did not hand over the prices. This build's storage key may be wrong.")
        XCTAssertFalse(FileManager.default.fileExists(atPath: manager.fileURL.path))
    }

    // TECH-SPEC section 8: a file that fails its check is never swapped in; the previous file stays.
    func testFileThatFailsItsChecksumIsNotUsed() async throws {
        let (sample, _) = try BackendContract.manifest()
        let manager = makeManager()
        await manager.fetchNow()
        let installed = try Data(contentsOf: manager.fileURL)

        try publish(edit: { $0["catalogue_version"] = "\(sample.catalogueVersion)-next" }, gzip: { $0[$0.count / 2] ^= 0xFF })
        await manager.fetchNow()
        XCTAssertEqual(manager.lastError, "The downloaded prices did not match their checksum and were not used.")
        XCTAssertEqual(installedVersion(manager), sample.catalogueVersion)
        XCTAssertEqual(try Data(contentsOf: manager.fileURL), installed)
    }

    // TECH-SPEC section 8: refuse a file whose min_reader_schema is above the app's own.
    func testNewerFormatIsRefused() async throws {
        try publish(edit: { $0["min_reader_schema"] = CatalogueDatabase.schemaVersion + 1 })
        let manager = makeManager()
        await manager.fetchNow()
        XCTAssertEqual(manager.lastError, "This version of Loont is too old for the newest prices. It keeps the prices it has.")
        XCTAssertEqual(StubStorage.requests.count, 1, "the file itself is not downloaded")
        XCTAssertEqual(manager.state, .missing)
    }

    // TECH-SPEC section 11, App download: "offline it keeps the last file", also after the app starts again.
    func testOfflineKeepsTheLastFile() async throws {
        let (sample, _) = try BackendContract.manifest()
        let manager = makeManager()
        await manager.fetchNow()
        StubStorage.offline = true
        await manager.fetchNow()
        XCTAssertEqual(manager.lastError, "Loont could not reach the price storage. It keeps the prices it has.")
        XCTAssertEqual(installedVersion(manager), sample.catalogueVersion)

        let relaunched = makeManager()
        XCTAssertEqual(installedVersion(relaunched), sample.catalogueVersion)
        await relaunched.fetchNow()
        XCTAssertEqual(installedVersion(relaunched), sample.catalogueVersion)
        XCTAssertTrue(relaunched.hasPrices)
    }

    // A device that ran the build before format 2 holds a format 1 file; the app replaces it instead of failing.
    func testEarlierFormatFileIsReplacedBySeed() throws {
        let path = directory.appendingPathComponent("catalogue.sqlite").path
        try CatalogueDatabase(path: path, readOnly: false).execute("CREATE TABLE manifest(key TEXT PRIMARY KEY, value TEXT NOT NULL); INSERT INTO manifest VALUES('schema_version', '1'), ('catalogue_version', 'dev-sample-2026-10-30');")
        let seedURL = try XCTUnwrap(Bundle(for: AppModel.self).url(forResource: "seed", withExtension: "json"))
        let manager = CatalogueManager(directory: directory, seedURL: seedURL)
        manager.load()
        XCTAssertTrue(manager.hasPrices)
        XCTAssertEqual(try manager.database?.info()?.schemaVersion, CatalogueDatabase.schemaVersion)
    }
}
