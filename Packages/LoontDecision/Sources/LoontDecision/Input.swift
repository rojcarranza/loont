// The input to one verdict. Everything is plain data: chain ids in ASCII
// ("jumbo", "dirk"), money in integer cents, distance in metres, quantities in
// thousandths. The app and the pipeline both build this from the catalogue;
// nothing here knows about dates, formatting or a user interface.

/// How a chain's prices stand on the day of the verdict.
public enum ChainStatus: String, Codable, Sendable, Equatable {
    /// Prices fetched within the stale window (48 hours, PRD P0-3).
    case fresh
    /// Prices older than the stale window. The chain is left out and named.
    case stale
    /// No prices at all (Lidl in v1). Never wins, never totals.
    case noData = "no_data"
}

/// One chain the shopper can reach, with the distance to its nearest store.
public struct ChainInput: Codable, Sendable, Equatable {
    public var id: String
    public var status: ChainStatus
    /// Distance from where the shopper leaves to the nearest store, in metres.
    /// `nil` when no store was found or the distance is unknown.
    public var distanceMeters: Int?
    /// Whether this chain sells groceries online (AH, Jumbo, Plus, Dirk; not Aldi or Lidl).
    public var sellsOnline: Bool

    public init(id: String, status: ChainStatus = .fresh, distanceMeters: Int? = nil, sellsOnline: Bool = false) {
        self.id = id
        self.status = status
        self.distanceMeters = distanceMeters
        self.sellsOnline = sellsOnline
    }

    enum CodingKeys: String, CodingKey {
        case id, status
        case distanceMeters = "distance_m"
        case sellsOnline = "sells_online"
    }
}

/// How confidently a chain's product matches the list item (PRD P0-2).
public enum MatchTier: String, Codable, Sendable, Equatable, Comparable {
    /// Same barcode.
    case exact
    /// Same brand and size, different barcode.
    case brandSize = "brand_size"
    /// The chain's own brand in the same size.
    case houseBrandSubstitute = "house_brand_substitute"
    /// Same category, different brand and size.
    case categoryGeneric = "category_generic"

    /// Tiers that survive a brand lock.
    public var keepsBrand: Bool { self == .exact || self == .brandSize }

    /// Tiers that the List screen shows as a substitute rather than an exact match.
    public var isSubstitute: Bool { !keepsBrand }

    private var rank: Int {
        switch self {
        case .exact: 0
        case .brandSize: 1
        case .houseBrandSubstitute: 2
        case .categoryGeneric: 3
        }
    }

    public static func < (lhs: MatchTier, rhs: MatchTier) -> Bool { lhs.rank < rhs.rank }
}

/// A chain's offer for one list item.
public struct Offer: Codable, Sendable, Equatable {
    /// Price for one unit of the item, in cents, after promotions.
    public var priceCents: Int
    public var tier: MatchTier
    /// Whether the chain sells this product online, when known.
    public var availableOnline: Bool?

    public init(priceCents: Int, tier: MatchTier = .exact, availableOnline: Bool? = nil) {
        self.priceCents = priceCents
        self.tier = tier
        self.availableOnline = availableOnline
    }

    enum CodingKeys: String, CodingKey {
        case priceCents = "price_cents"
        case tier
        case availableOnline = "available_online"
    }
}

/// One line of the shopping list.
public struct ItemInput: Codable, Sendable, Equatable {
    /// Chain-neutral product group id from the catalogue.
    public var group: String
    /// Quantity in thousandths: 2000 is two pieces, 1500 is 1.5 kg.
    public var quantityMilli: Int
    /// Only exact and brand-and-size matches count when locked (PRD P0-2).
    public var brandLocked: Bool
    /// The offer per chain id. A chain without an entry has no match for the item.
    public var offers: [String: Offer]

    public init(group: String, quantityMilli: Int = 1000, brandLocked: Bool = false, offers: [String: Offer]) {
        self.group = group
        self.quantityMilli = quantityMilli
        self.brandLocked = brandLocked
        self.offers = offers
    }

    enum CodingKeys: String, CodingKey {
        case group
        case quantityMilli = "quantity_milli"
        case brandLocked = "brand_locked"
        case offers
    }
}

/// Everything the engine needs for one list.
public struct DecisionInput: Codable, Sendable, Equatable {
    public var usualChain: String
    /// "Worth it from": the saving another store must bring, in cents. Default EUR 3 (PRD P0-6).
    public var thresholdCents: Int
    /// Maximum stores per trip, 1 to 3. Default 2 (PRD P0-6).
    public var maxStores: Int
    /// A chain must cover at least this share of the items to be compared at all.
    public var minCoveragePercent: Int
    public var chains: [ChainInput]
    public var items: [ItemInput]

    public init(usualChain: String, thresholdCents: Int = 300, maxStores: Int = 2, minCoveragePercent: Int = 60, chains: [ChainInput], items: [ItemInput]) {
        self.usualChain = usualChain
        self.thresholdCents = thresholdCents
        self.maxStores = maxStores
        self.minCoveragePercent = minCoveragePercent
        self.chains = chains
        self.items = items
    }

    enum CodingKeys: String, CodingKey {
        case usualChain = "usual_chain"
        case thresholdCents = "threshold_cents"
        case maxStores = "max_stores"
        case minCoveragePercent = "min_coverage_percent"
        case chains, items
    }
}
