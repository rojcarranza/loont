// Plain SQLite through the system library (TECH-RESEARCH §4: no GRDB). The
// reader opens price file format 2 read-only; the writer builds one from the
// development seed with the same tables.
import Foundation
import LoontDecision
import SQLite3

nonisolated final class CatalogueDatabase: @unchecked Sendable {
    enum Failure: Error, CustomStringConvertible {
        case open(String)
        case prepare(String, String)
        case step(String)

        var description: String {
            switch self {
            case .open(let message): "could not open the catalogue: \(message)"
            case .prepare(let sql, let message): "bad statement \(sql): \(message)"
            case .step(let message): "statement failed: \(message)"
            }
        }
    }

    private let handle: OpaquePointer
    private let lock = NSLock()
    private static let transient = unsafeBitCast(-1, to: sqlite3_destructor_type.self)

    /// The newest price file format this app reads; a manifest whose `min_reader_schema` is higher is refused.
    static let schemaVersion = 2

    /// loont-backend's contract/schema.sql at the version the app takes the engine from; `ContractTests` checks they agree.
    static let schema = """
    CREATE TABLE meta (key TEXT PRIMARY KEY, value TEXT NOT NULL);
    CREATE TABLE chain (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        aliases TEXT NOT NULL DEFAULT '',
        fetched_at TEXT,
        status TEXT NOT NULL,
        product_count INTEGER NOT NULL,
        sells_online INTEGER NOT NULL DEFAULT 0,
        shop_url TEXT,
        search_url TEXT,
        online_note TEXT
    );
    CREATE TABLE product_group (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        hint TEXT,
        unit TEXT NOT NULL,
        step_milli INTEGER NOT NULL,
        default_milli INTEGER NOT NULL,
        category TEXT NOT NULL,
        brand TEXT,
        search_text TEXT NOT NULL,
        sort INTEGER NOT NULL
    );
    CREATE TABLE product (
        id TEXT PRIMARY KEY,
        chain_id TEXT NOT NULL REFERENCES chain(id),
        group_id TEXT NOT NULL REFERENCES product_group(id),
        source_id TEXT NOT NULL,
        name TEXT NOT NULL,
        brand TEXT,
        ean TEXT,
        size_text TEXT NOT NULL,
        size_amount REAL,
        size_unit TEXT,
        price_cents INTEGER NOT NULL,
        unit_price_cents INTEGER,
        tier TEXT NOT NULL,
        product_url TEXT,
        available_online INTEGER NOT NULL DEFAULT 0,
        is_representative INTEGER NOT NULL DEFAULT 0,
        UNIQUE (chain_id, source_id)
    );
    CREATE INDEX product_group_chain ON product (group_id, chain_id);
    """

    /// Dates are UTC ISO text to the second, "2026-11-02T05:00:00Z".
    static func date(_ text: String) -> Date? {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime]
        return f.date(from: text)
    }

    static func text(_ date: Date) -> String {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime]
        return f.string(from: date)
    }

    init(path: String, readOnly: Bool) throws {
        var pointer: OpaquePointer?
        let flags = readOnly ? SQLITE_OPEN_READONLY : (SQLITE_OPEN_READWRITE | SQLITE_OPEN_CREATE)
        guard sqlite3_open_v2(path, &pointer, flags | SQLITE_OPEN_FULLMUTEX, nil) == SQLITE_OK, let pointer else {
            let message = pointer.map { String(cString: sqlite3_errmsg($0)) } ?? "unknown"
            if let pointer { sqlite3_close(pointer) }
            throw Failure.open(message)
        }
        handle = pointer
    }

    deinit {
        sqlite3_close(handle)
    }

    // MARK: Low level

    func execute(_ sql: String) throws {
        lock.lock(); defer { lock.unlock() }
        var error: UnsafeMutablePointer<CChar>?
        guard sqlite3_exec(handle, sql, nil, nil, &error) == SQLITE_OK else {
            let message = error.map { String(cString: $0) } ?? "unknown"
            sqlite3_free(error)
            throw Failure.step(message)
        }
    }

    enum Value {
        case text(String?)
        case int(Int?)
        case double(Double?)
    }

    struct Row {
        fileprivate let statement: OpaquePointer

        func text(_ index: Int32) -> String? {
            guard let pointer = sqlite3_column_text(statement, index) else { return nil }
            return String(cString: pointer)
        }
        func int(_ index: Int32) -> Int? {
            sqlite3_column_type(statement, index) == SQLITE_NULL ? nil : Int(sqlite3_column_int64(statement, index))
        }
        func double(_ index: Int32) -> Double? {
            sqlite3_column_type(statement, index) == SQLITE_NULL ? nil : sqlite3_column_double(statement, index)
        }
        func bool(_ index: Int32) -> Bool { (int(index) ?? 0) != 0 }
        func date(_ index: Int32) -> Date? { text(index).flatMap(CatalogueDatabase.date) }
    }

    func query<T>(_ sql: String, _ values: [Value] = [], _ map: (Row) -> T) throws -> [T] {
        lock.lock(); defer { lock.unlock() }
        var statement: OpaquePointer?
        guard sqlite3_prepare_v2(handle, sql, -1, &statement, nil) == SQLITE_OK, let statement else {
            throw Failure.prepare(sql, String(cString: sqlite3_errmsg(handle)))
        }
        defer { sqlite3_finalize(statement) }
        try bind(values, to: statement)
        var rows: [T] = []
        while true {
            let code = sqlite3_step(statement)
            if code == SQLITE_ROW {
                rows.append(map(Row(statement: statement)))
            } else if code == SQLITE_DONE {
                break
            } else {
                throw Failure.step(String(cString: sqlite3_errmsg(handle)))
            }
        }
        return rows
    }

    func run(_ sql: String, _ values: [Value]) throws {
        _ = try query(sql, values) { _ in () }
    }

    private func bind(_ values: [Value], to statement: OpaquePointer) throws {
        for (offset, value) in values.enumerated() {
            let index = Int32(offset + 1)
            let code: Int32
            switch value {
            case .text(let text?): code = sqlite3_bind_text(statement, index, text, -1, CatalogueDatabase.transient)
            case .int(let int?): code = sqlite3_bind_int64(statement, index, Int64(int))
            case .double(let double?): code = sqlite3_bind_double(statement, index, double)
            case .text(nil), .int(nil), .double(nil): code = sqlite3_bind_null(statement, index)
            }
            guard code == SQLITE_OK else { throw Failure.step(String(cString: sqlite3_errmsg(handle))) }
        }
    }

    // MARK: Typed reads

    func meta() throws -> [String: String] {
        var result: [String: String] = [:]
        for (key, value) in try query("SELECT key, value FROM meta", []) { ($0.text(0) ?? "", $0.text(1) ?? "") } {
            result[key] = value
        }
        return result
    }

    func info() throws -> CatalogueInfo? {
        let meta = try meta()
        guard let version = meta["catalogue_version"], let generated = meta["generated_at"].flatMap(CatalogueDatabase.date) else { return nil }
        return CatalogueInfo(version: version, generatedAt: generated, source: meta["source"] ?? "", schemaVersion: Int(meta["schema_version"] ?? "") ?? 0)
    }

    /// A chain the source had no rows for is "missing" and has no prices, whatever its date says.
    func chains() throws -> [Chain] {
        try query("SELECT id, name, aliases, sells_online, shop_url, search_url, online_note, fetched_at, status FROM chain ORDER BY name", []) { row in
            Chain(id: row.text(0) ?? "", name: row.text(1) ?? "", aliases: (row.text(2) ?? "").split(separator: "|").map(String.init), sellsOnline: row.bool(3), shopURL: row.text(4), searchURL: row.text(5), onlineNote: row.text(6), fetchedAt: row.text(8) == "missing" ? nil : row.date(7))
        }
    }

    private static let groupColumns = "id, name, hint, unit, step_milli, default_milli, category, brand, search_text, sort"

    private static func group(from row: Row) -> ProductGroup {
        ProductGroup(id: row.text(0) ?? "", name: row.text(1) ?? "", hint: row.text(2), unit: row.text(3) ?? "×", stepMilli: row.int(4) ?? 1000, defaultMilli: row.int(5) ?? 1000, category: row.text(6) ?? "", brand: row.text(7), searchText: row.text(8) ?? "", sort: row.int(9) ?? 0)
    }

    /// Groups whose search text holds every word of the query, in catalogue order.
    func searchGroups(_ text: String, limit: Int = 30) throws -> [ProductGroup] {
        let words = CatalogueDatabase.normalise(text).split(separator: " ").map(String.init).filter { !$0.isEmpty }
        guard !words.isEmpty else {
            return try query("SELECT \(CatalogueDatabase.groupColumns) FROM product_group ORDER BY sort LIMIT ?", [.int(limit)], CatalogueDatabase.group)
        }
        let clause = words.map { _ in "search_text LIKE ?" }.joined(separator: " AND ")
        let values = words.map { Value.text("%\($0)%") } + [.int(limit)]
        return try query("SELECT \(CatalogueDatabase.groupColumns) FROM product_group WHERE \(clause) ORDER BY sort LIMIT ?", values, CatalogueDatabase.group)
    }

    func group(id: String) throws -> ProductGroup? {
        try query("SELECT \(CatalogueDatabase.groupColumns) FROM product_group WHERE id = ?", [.text(id)], CatalogueDatabase.group).first
    }

    func allGroups() throws -> [ProductGroup] {
        try query("SELECT \(CatalogueDatabase.groupColumns) FROM product_group ORDER BY sort", [], CatalogueDatabase.group)
    }

    private static let productColumns = "id, chain_id, group_id, name, brand, size_text, size_amount, size_unit, price_cents, tier, product_url, available_online"

    private static func product(from row: Row) -> Product {
        Product(id: row.text(0) ?? "", chainID: row.text(1) ?? "", groupID: row.text(2) ?? "", name: row.text(3) ?? "", brand: row.text(4), sizeText: row.text(5), sizeAmount: row.double(6), sizeUnit: row.text(7), priceCents: row.int(8) ?? 0, tier: MatchTier(rawValue: row.text(9) ?? "") ?? .categoryGeneric, productURL: row.text(10), availableOnline: row.bool(11))
    }

    // The verdict prices each chain's representative product for a group (TECH-SPEC section 5).

    func products(groupID: String) throws -> [Product] {
        try query("SELECT \(CatalogueDatabase.productColumns) FROM product WHERE group_id = ? AND is_representative = 1 ORDER BY chain_id", [.text(groupID)], CatalogueDatabase.product)
    }

    func products(groupIDs: [String]) throws -> [Product] {
        guard !groupIDs.isEmpty else { return [] }
        let marks = groupIDs.map { _ in "?" }.joined(separator: ",")
        return try query("SELECT \(CatalogueDatabase.productColumns) FROM product WHERE group_id IN (\(marks)) AND is_representative = 1 ORDER BY group_id, chain_id", groupIDs.map { Value.text($0) }, CatalogueDatabase.product)
    }

    func allProducts() throws -> [Product] {
        try query("SELECT \(CatalogueDatabase.productColumns) FROM product WHERE is_representative = 1 ORDER BY group_id, chain_id", [], CatalogueDatabase.product)
    }

    /// Lowercase, no accents, single spaces: the form `search_text` is stored in.
    static func normalise(_ text: String) -> String {
        text.folding(options: [.diacriticInsensitive, .caseInsensitive, .widthInsensitive], locale: Locale(identifier: "nl"))
            .lowercased()
            .replacingOccurrences(of: "[^a-z0-9 ]", with: " ", options: .regularExpression)
            .replacingOccurrences(of: " +", with: " ", options: .regularExpression)
            .trimmingCharacters(in: .whitespaces)
    }
}
