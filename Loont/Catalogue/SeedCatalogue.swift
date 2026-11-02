// A development catalogue from a JSON seed, written into the same SQLite shape
// the pipeline will publish. Sample prices only: Checkjebon data never ships
// (PRD §5), so the bundled seed is made-up but plausible development data.
import Foundation
import LoontDecision

nonisolated struct SeedCatalogue: Decodable, Sendable {
    struct SeedChain: Decodable, Sendable {
        var id: String
        var name: String
        var aliases: [String]
        var sellsOnline: Bool
        var shopURL: String?
        var searchURL: String?
        var onlineNote: String?
        /// "today" for fresh prices, "none" for a chain without prices.
        var fetched: String

        enum CodingKeys: String, CodingKey {
            case id, name, aliases, fetched
            case sellsOnline = "sells_online"
            case shopURL = "shop_url"
            case searchURL = "search_url"
            case onlineNote = "online_note"
        }
    }

    struct SeedGroup: Decodable, Sendable {
        var id: String
        var name: String
        var hint: String?
        var unit: String
        var stepMilli: Int
        var defaultMilli: Int
        var category: String
        var brand: String?
        var search: String

        enum CodingKeys: String, CodingKey {
            case id, name, hint, unit, category, brand, search
            case stepMilli = "step_milli"
            case defaultMilli = "default_milli"
        }
    }

    struct SeedProduct: Decodable, Sendable {
        var chain: String
        var group: String
        var name: String
        var brand: String?
        var size: String?
        var unitPrice: String?
        var priceCents: Int
        var tier: String
        var url: String?
        var online: Bool

        enum CodingKeys: String, CodingKey {
            case chain, group, name, brand, size, tier, url, online
            case unitPrice = "unit_price"
            case priceCents = "price_cents"
        }
    }

    var catalogueVersion: String
    var source: String
    var chains: [SeedChain]
    var groups: [SeedGroup]
    var products: [SeedProduct]

    enum CodingKeys: String, CodingKey {
        case source, chains, groups, products
        case catalogueVersion = "catalogue_version"
    }

    static func load(from url: URL) throws -> SeedCatalogue {
        try JSONDecoder().decode(SeedCatalogue.self, from: Data(contentsOf: url))
    }

    /// The pipeline's fetch time for "today": 06:10 local, the time the wireframes show.
    static func fetchTime(on day: Date, calendar: Calendar = .current) -> Date {
        var components = calendar.dateComponents([.year, .month, .day], from: day)
        components.hour = 6
        components.minute = 10
        return calendar.date(from: components) ?? day
    }

    /// Writes the seed into a new SQLite file. `fetchedAt` overrides a chain's fetch time; a key with a nil value means no prices.
    func write(to url: URL, now: Date, fetchedAt overrides: [String: Date?] = [:]) throws {
        try? FileManager.default.removeItem(at: url)
        let db = try CatalogueDatabase(path: url.path, readOnly: false)
        try db.execute(CatalogueDatabase.schema)
        try db.execute("BEGIN")
        let generated = SeedCatalogue.fetchTime(on: now)
        let manifest: [(String, String)] = [
            ("schema_version", "\(CatalogueDatabase.schemaVersion)"),
            ("catalogue_version", catalogueVersion),
            ("generated_at", "\(Int(generated.timeIntervalSince1970))"),
            ("source", source),
        ]
        for (key, value) in manifest {
            try db.run("INSERT OR REPLACE INTO manifest(key, value) VALUES(?, ?)", [.text(key), .text(value)])
        }
        for chain in chains {
            let fetchedAt: Date?
            if let override = overrides[chain.id] {
                fetchedAt = override
            } else {
                fetchedAt = chain.fetched == "none" ? nil : generated
            }
            try db.run("INSERT INTO chains(id, name, aliases, sells_online, shop_url, search_url, online_note, fetched_at) VALUES(?,?,?,?,?,?,?,?)", [
                .text(chain.id), .text(chain.name), .text(chain.aliases.joined(separator: "|")), .int(chain.sellsOnline ? 1 : 0),
                .text(chain.shopURL), .text(chain.searchURL), .text(chain.onlineNote), .int(fetchedAt.map { Int($0.timeIntervalSince1970) }),
            ])
        }
        for (index, group) in groups.enumerated() {
            let searchText = CatalogueDatabase.normalise([group.name, group.hint ?? "", group.search, group.brand ?? ""].joined(separator: " "))
            try db.run("INSERT INTO product_groups(id, name, hint, unit, step_milli, default_milli, category, brand, search_text, sort) VALUES(?,?,?,?,?,?,?,?,?,?)", [
                .text(group.id), .text(group.name), .text(group.hint), .text(group.unit), .int(group.stepMilli), .int(group.defaultMilli), .text(group.category), .text(group.brand), .text(searchText), .int(index),
            ])
        }
        for product in products {
            try db.run("INSERT INTO products(id, chain_id, group_id, name, brand, size_text, unit_price_text, price_cents, tier, product_url, available_online) VALUES(?,?,?,?,?,?,?,?,?,?,?)", [
                .text("\(product.chain):\(product.group)"), .text(product.chain), .text(product.group), .text(product.name), .text(product.brand), .text(product.size), .text(product.unitPrice), .int(product.priceCents), .text(product.tier), .text(product.url), .int(product.online ? 1 : 0),
            ])
        }
        try db.execute("COMMIT")
    }
}
