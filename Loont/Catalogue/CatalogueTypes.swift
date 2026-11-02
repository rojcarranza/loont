// The read-only price catalogue (PRD P0-3, TECH-RESEARCH §7): integer cents,
// UTC dates, ASCII chain ids, a chain-neutral product group per list item.
// This is the contract the pipeline in loont-backend writes to.
import Foundation
import LoontDecision

nonisolated struct Chain: Identifiable, Hashable, Codable, Sendable {
    var id: String
    var name: String
    /// Store names on the map that count as this chain ("PLUS", "Albert Heijn XL").
    var aliases: [String]
    /// Whether the chain sells groceries online (AH, Jumbo, Plus, Dirk; not Aldi or Lidl).
    var sellsOnline: Bool
    var shopURL: String?
    /// Search page with `{q}` for the product name, used where a product has no link of its own.
    var searchURL: String?
    /// "delivery or pick-up".
    var onlineNote: String?
    /// When the pipeline last fetched this chain. `nil` means no prices at all.
    var fetchedAt: Date?

    var host: String {
        guard let shopURL, let url = URL(string: shopURL), let host = url.host else { return name }
        return host.hasPrefix("www.") ? String(host.dropFirst(4)) : host
    }
}

nonisolated struct ProductGroup: Identifiable, Hashable, Codable, Sendable {
    var id: String
    /// English name, e.g. "Semi-skimmed milk 1 L".
    var name: String
    /// Dutch name as the chains sell it, e.g. "Halfvolle melk".
    var hint: String?
    /// "×" for pieces, "kg" for weight.
    var unit: String
    var stepMilli: Int
    var defaultMilli: Int
    var category: String
    /// The brand a branded group holds to; nil for a generic staple.
    var brand: String?
    var searchText: String
    var sort: Int
}

nonisolated struct Product: Identifiable, Hashable, Codable, Sendable {
    var id: String
    var chainID: String
    var groupID: String
    var name: String
    var brand: String?
    var sizeText: String?
    var unitPriceText: String?
    var priceCents: Int
    var tier: MatchTier
    var productURL: String?
    var availableOnline: Bool
}

nonisolated struct CatalogueInfo: Hashable, Codable, Sendable {
    var version: String
    var generatedAt: Date
    var source: String
    var schemaVersion: Int
}

nonisolated enum CatalogueRules {
    /// A chain older than this is stale and left out (PRD P0-3).
    static let staleAfter: TimeInterval = 48 * 60 * 60

    static func status(fetchedAt: Date?, now: Date) -> ChainStatus {
        guard let fetchedAt else { return .noData }
        return now.timeIntervalSince(fetchedAt) > staleAfter ? .stale : .fresh
    }
}
