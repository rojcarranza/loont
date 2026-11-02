// The result of one verdict. Reasons are codes, never sentences: each app
// words them in its own language (TECH-RESEARCH section 7).

public enum Verdict: String, Codable, Sendable, Equatable {
    /// "Worth it." Another store, or a split, clears the threshold.
    case go
    /// "Not worth it." Stay with the usual store.
    case stay
    /// Too few comparable prices for an honest answer (PRD P0-9).
    case noVerdict = "no_verdict"
}

public enum Reason: String, Codable, Sendable, Equatable, CaseIterable {
    case savingMeetsThreshold = "saving_meets_threshold"
    case savingUnderThreshold = "saving_under_threshold"
    case usualIsCheapest = "usual_is_cheapest"
    case splitSavesMore = "split_saves_more"
    case splitUnderThreshold = "split_under_threshold"
    case chainStale = "chain_stale"
    case chainNoData = "chain_no_data"
    case chainTooFewComparable = "chain_too_few_comparable"
    case tooFewComparableItems = "too_few_comparable_items"
    case emptyList = "empty_list"
    case usualChainUnavailable = "usual_chain_unavailable"
    case substituteExcludedByBrandLock = "substitute_excluded_by_brand_lock"
}

/// Why a chain is left out of the verdict.
public enum ChainExclusion: String, Codable, Sendable, Equatable {
    case stale
    case noData = "no_data"
    case tooFewComparable = "too_few_comparable"
}

public enum StrategyKind: String, Codable, Sendable, Equatable {
    /// Everything at one store other than the usual one.
    case single
    /// Everything at the usual store.
    case usual
    /// The best split over two or more stores.
    case split
}

/// One way to shop the list.
public struct Strategy: Codable, Sendable, Equatable {
    public var kind: StrategyKind
    /// Chain ids, in the contract's tie-break order (alphabetical).
    public var chains: [String]
    /// Total over the items this strategy covers, in cents.
    public var totalCents: Int
    /// Items covered by at least one chain in the strategy.
    public var coveredItemCount: Int
    /// Saving compared with the usual store on the items both cover, in cents. Negative when dearer.
    public var savingCents: Int
    /// Extra distance compared with going to the usual store only, in metres. `nil` when unknown.
    public var extraDistanceMeters: Int?
    public var recommended: Bool

    enum CodingKeys: String, CodingKey {
        case kind, chains
        case totalCents = "total_cents"
        case coveredItemCount = "covered_item_count"
        case savingCents = "saving_cents"
        case extraDistanceMeters = "extra_distance_m"
        case recommended
    }
}

/// The list totalled at one chain, for Compare per store.
public struct ChainTotal: Codable, Sendable, Equatable {
    public var chain: String
    /// `nil` when the chain is excluded for no data or stale prices.
    public var totalCents: Int?
    public var matchedCount: Int
    public var itemCount: Int
    /// Fewer items matched than the list holds: the total carries an asterisk.
    public var partial: Bool
    public var excluded: ChainExclusion?
    public var distanceMeters: Int?
    public var isUsual: Bool
    public var isRecommended: Bool

    enum CodingKeys: String, CodingKey {
        case chain
        case totalCents = "total_cents"
        case matchedCount = "matched_count"
        case itemCount = "item_count"
        case partial, excluded
        case distanceMeters = "distance_m"
        case isUsual = "is_usual"
        case isRecommended = "is_recommended"
    }
}

/// How one item fares at the recommended strategy, for the "Why" line.
public struct ItemOutcome: Codable, Sendable, Equatable {
    public var group: String
    /// Whether the recommended strategy has a usable match for the item.
    public var comparableAtRecommended: Bool
    /// Whether the recommended strategy's price is below the usual store's.
    public var cheaperAtRecommended: Bool
    /// A substitute was dropped at one or more chains because the brand is locked.
    public var substituteExcludedByBrandLock: Bool

    enum CodingKeys: String, CodingKey {
        case group
        case comparableAtRecommended = "comparable_at_recommended"
        case cheaperAtRecommended = "cheaper_at_recommended"
        case substituteExcludedByBrandLock = "substitute_excluded_by_brand_lock"
    }
}

public struct Decision: Codable, Sendable, Equatable {
    public var verdict: Verdict
    /// The recommended way to shop. The usual store when the verdict is `stay`; `nil` for `noVerdict`.
    public var recommended: Strategy?
    /// The strategies shown under the verdict: cheapest single store, usual store, best split.
    public var strategies: [Strategy]
    /// Saving of the recommendation against the usual store, in cents. 0 when staying.
    public var savingCents: Int
    /// The cheapest other single store, even when it does not clear the threshold.
    public var bestAlternative: Strategy?
    /// What the best split saves beyond the recommendation with one store fewer, in cents.
    public var splitAdditionalSavingCents: Int?
    public var chainTotals: [ChainTotal]
    public var items: [ItemOutcome]
    public var reasons: [Reason]
    /// Chains left out, with the reason, in alphabetical order.
    public var excludedChains: [String: ChainExclusion]
    public var comparableItemCount: Int
    public var itemCount: Int

    enum CodingKeys: String, CodingKey {
        case verdict, recommended, strategies
        case savingCents = "saving_cents"
        case bestAlternative = "best_alternative"
        case splitAdditionalSavingCents = "split_additional_saving_cents"
        case chainTotals = "chain_totals"
        case items, reasons
        case excludedChains = "excluded_chains"
        case comparableItemCount = "comparable_item_count"
        case itemCount = "item_count"
    }
}
