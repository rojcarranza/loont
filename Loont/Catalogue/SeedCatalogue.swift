// A development catalogue from a JSON seed, written as price file format 2,
// the shape the pipeline publishes. Sample prices only: Checkjebon data never
// ships (PRD §5), so the bundled seed is made-up but plausible development data.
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
        /// Grams, millilitres or pieces, as the pipeline reduces a size.
        var sizeAmount: Double?
        var sizeUnit: String?
        /// Per 100 g, per 100 ml or per piece.
        var unitPriceCents: Int?
        var priceCents: Int
        var tier: String
        var url: String?
        var online: Bool

        enum CodingKeys: String, CodingKey {
            case chain, group, name, brand, size, tier, url, online
            case sizeAmount = "size_amount"
            case sizeUnit = "size_unit"
            case unitPriceCents = "unit_price_cents"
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
        let meta: [(String, String)] = [
            ("schema_version", "\(CatalogueDatabase.schemaVersion)"),
            ("catalogue_version", catalogueVersion),
            ("generated_at", CatalogueDatabase.text(generated)),
            ("source", source),
            ("licensed", "false"),
        ]
        for (key, value) in meta {
            try db.run("INSERT OR REPLACE INTO meta(key, value) VALUES(?, ?)", [.text(key), .text(value)])
        }
        for chain in chains {
            let fetchedAt: Date?
            if let override = overrides[chain.id] {
                fetchedAt = override
            } else {
                fetchedAt = chain.fetched == "none" ? nil : generated
            }
            let count = products.filter { $0.chain == chain.id }.count
            try db.run("INSERT INTO chain(id, name, aliases, fetched_at, status, product_count, sells_online, shop_url, search_url, online_note) VALUES(?,?,?,?,?,?,?,?,?,?)", [
                .text(chain.id), .text(chain.name), .text(chain.aliases.joined(separator: "|")), .text(fetchedAt.map(CatalogueDatabase.text)),
                .text(fetchedAt == nil ? "missing" : "fresh"), .int(count), .int(chain.sellsOnline ? 1 : 0),
                .text(chain.shopURL), .text(chain.searchURL), .text(chain.onlineNote),
            ])
        }
        for (index, group) in groups.enumerated() {
            let searchText = CatalogueDatabase.normalise([group.name, group.hint ?? "", group.search, group.brand ?? ""].joined(separator: " "))
            try db.run("INSERT INTO product_group(id, name, hint, unit, step_milli, default_milli, category, brand, search_text, sort) VALUES(?,?,?,?,?,?,?,?,?,?)", [
                .text(group.id), .text(group.name), .text(group.hint), .text(group.unit), .int(group.stepMilli), .int(group.defaultMilli), .text(group.category), .text(group.brand), .text(searchText), .int(index),
            ])
        }
        // The seed has one product per chain per group, so each is its chain's representative and its source id is the group's.
        for product in products {
            try db.run("INSERT INTO product(id, chain_id, group_id, source_id, name, brand, size_text, size_amount, size_unit, price_cents, unit_price_cents, tier, product_url, available_online, is_representative) VALUES(?,?,?,?,?,?,?,?,?,?,?,?,?,?,1)", [
                .text("\(product.chain):\(product.group)"), .text(product.chain), .text(product.group), .text(product.group), .text(product.name), .text(product.brand),
                .text(product.size ?? ""), .double(product.sizeAmount), .text(product.sizeUnit), .int(product.priceCents), .int(product.unitPriceCents),
                .text(product.tier), .text(product.url), .int(product.online ? 1 : 0),
            ])
        }
        try db.execute("COMMIT")
    }
}
