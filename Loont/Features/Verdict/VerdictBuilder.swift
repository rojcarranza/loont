// Turns a list, the catalogue, the stores and the settings into a
// DecisionInput, runs LoontDecision, and words the result for the screens.
// Reasons stay codes in the package; the sentences live here, in English,
// through the String Catalog.
import Foundation
import LoontDecision

/// Everything the Verdict, Compare, Item and Buy screens show for one list.
struct VerdictResult {
    struct ChainRow: Identifiable {
        var id: String { chain.id }
        var chain: Chain
        var total: ChainTotal
        var status: ChainStatus
        var distanceMeters: Int?
        var store: StoreLocation?
        var onlineCount: Int
    }

    struct ItemRow: Identifiable {
        var id: UUID { item.id }
        var item: ListItem
        var offers: [String: Product]
        var dot: MatchDotState
        var outcome: ItemOutcome?
    }

    var decision: Decision
    var input: DecisionInput
    var list: GroceryList
    /// The list's edit time when this was built; the cache compares it with the live list.
    var listUpdatedAt: Date
    var usual: Chain
    var chains: [ChainRow]
    var items: [ItemRow]
    var priceDate: Date?
    var thresholdCents: Int

    var isWorthIt: Bool { decision.verdict == .go }
    var noVerdict: Bool { decision.verdict == .noVerdict }
    var recommendedChains: [Chain] { (decision.recommended?.chains ?? []).compactMap { id in chains.first { $0.id == id }?.chain } }
    var recommendedChain: Chain? { recommendedChains.first }
    var recommendedRow: ChainRow? { recommendedChain.flatMap { chain in chains.first { $0.id == chain.id } } }
    var usualRow: ChainRow? { chains.first { $0.id == usual.id } }

    func row(_ chainID: String) -> ChainRow? { chains.first { $0.id == chainID } }
    func name(_ chainID: String) -> String { row(chainID)?.chain.name ?? chainID.capitalized }
    func names(_ ids: [String]) -> String { ids.map(name).joined(separator: " + ") }

    var staleChains: [ChainRow] { chains.filter { $0.status == .stale } }
    var noDataChains: [ChainRow] { chains.filter { $0.status == .noData } }
    var tooFewChains: [ChainRow] { chains.filter { $0.total.excluded == .tooFewComparable && $0.status == .fresh } }
    var participatingCount: Int { chains.filter { $0.total.excluded == nil }.count }

    /// Count of items exact everywhere / with a substitute somewhere / not comparable.
    var dotCounts: (exact: Int, substitute: Int, none: Int) {
        (items.filter { $0.dot == .exact }.count, items.filter { $0.dot == .substitute }.count, items.filter { $0.dot == .none }.count)
    }

    /// "16 of 18 items are cheaper, chicken breast is not comparable there, and Dirk is 0.8 km further than Jumbo."
    var whyLine: String? {
        guard let recommended = recommendedChain, isWorthIt else { return nil }
        var parts: [String] = []
        let cheaper = decision.items.filter(\.cheaperAtRecommended).count
        parts.append(String(localized: "\(cheaper) of \(decision.itemCount) items are cheaper"))
        let missing = items.filter { $0.outcome?.comparableAtRecommended == false }.map { $0.item.name.lowercased() }
        if missing.count == 1 {
            parts.append(String(localized: "\(missing[0]) is not comparable there"))
        } else if missing.count > 1 {
            parts.append(String(localized: "\(missing.count) items are not comparable there"))
        }
        if let extra = decision.recommended?.extraDistanceMeters, let usualDistance = usualRow?.distanceMeters, let recDistance = recommendedRow?.distanceMeters {
            if extra > 0 {
                parts.append(String(localized: "\(recommended.name) is \(EuroFormat.kilometres(meters: recDistance - usualDistance)) further than \(usual.name)"))
            } else if recDistance < usualDistance {
                parts.append(String(localized: "\(recommended.name) is closer than \(usual.name)"))
            } else {
                parts.append(String(localized: "\(recommended.name) is as far as \(usual.name)"))
            }
        }
        if parts.count == 1 { return parts[0] + "." }
        let last = parts.removeLast()
        return parts.joined(separator: ", ") + String(localized: ", and ") + last + "."
    }

    /// The footer under the strategies: "Splitting saves another € 1.30, under your € 3 threshold. Lidl: no prices."
    var strategiesFooter: String {
        var sentences: [String] = []
        if input.maxStores > 1 {
            if let additional = decision.splitAdditionalSavingCents, let split = decision.strategies.first(where: { $0.kind == .split }) {
                if split.recommended {
                    sentences.append(String(localized: "Splitting saves another \(EuroFormat.string(cents: additional)), over your \(EuroFormat.short(cents: thresholdCents)) threshold."))
                } else if additional > 0 {
                    sentences.append(String(localized: "Splitting saves another \(EuroFormat.string(cents: additional)), under your \(EuroFormat.short(cents: thresholdCents)) threshold."))
                } else {
                    sentences.append(String(localized: "Splitting across two stores does not save more."))
                }
            } else if !noVerdict, participatingCount >= 2 {
                sentences.append(String(localized: "Splitting across two stores does not save more."))
            }
        }
        let noData = noDataChains.map(\.chain.name)
        if !noData.isEmpty {
            sentences.append(String(localized: "\(noData.joined(separator: ", ")): no prices."))
        }
        let stale = staleChains.map(\.chain.name)
        if !stale.isEmpty {
            sentences.append(String(localized: "\(stale.joined(separator: ", ")): prices out of date, left out."))
        }
        return sentences.joined(separator: " ")
    }
}

enum VerdictBuilder {
    /// Builds the verdict for a list from the installed catalogue. `nil` when there is no catalogue.
    static func build(list: GroceryList, app: AppModel) -> VerdictResult? {
        guard let db = app.catalogue.database, let usual = app.usualChain else { return nil }
        let items = list.sortedItems
        let settings = app.settings
        let now = app.catalogue.now()
        let products = (try? db.products(groupIDs: items.map(\.groupID))) ?? []
        var byGroup: [String: [Product]] = [:]
        for product in products { byGroup[product.groupID, default: []].append(product) }

        let chains = app.catalogue.chains
        let chainInputs = chains.map { chain in
            ChainInput(id: chain.id, status: CatalogueRules.status(fetchedAt: chain.fetchedAt, now: now), distanceMeters: app.stores.distanceMeters(to: chain.id, manual: settings.manualStores), sellsOnline: chain.sellsOnline)
        }

        var itemRows: [VerdictResult.ItemRow] = []
        var itemInputs: [ItemInput] = []
        let dataChains = chains.filter { CatalogueRules.status(fetchedAt: $0.fetchedAt, now: now) != .noData }
        for item in items {
            var offers: [String: Product] = [:]
            for product in byGroup[item.groupID] ?? [] {
                if let existing = offers[product.chainID] {
                    if product.tier < existing.tier || (product.tier == existing.tier && product.priceCents < existing.priceCents) { offers[product.chainID] = product }
                } else {
                    offers[product.chainID] = product
                }
            }
            let offerInputs = offers.mapValues { Offer(priceCents: $0.priceCents, tier: $0.tier, availableOnline: $0.availableOnline) }
            itemInputs.append(ItemInput(group: item.groupID, quantityMilli: item.quantityMilli, brandLocked: item.brandLocked, offers: offerInputs))
            itemRows.append(VerdictResult.ItemRow(item: item, offers: offers, dot: dot(for: item, offers: offers, dataChains: dataChains, usual: usual.id), outcome: nil))
        }

        let input = DecisionInput(usualChain: usual.id, thresholdCents: settings.thresholdCents, maxStores: settings.maxStores, chains: chainInputs, items: itemInputs)
        let decision = DecisionEngine.decide(input)
        for index in itemRows.indices {
            itemRows[index].outcome = decision.items.first { $0.group == itemRows[index].item.groupID }
        }
        let chainRows = chains.compactMap { chain -> VerdictResult.ChainRow? in
            guard let total = decision.chainTotals.first(where: { $0.chain == chain.id }) else { return nil }
            let onlineCount = itemRows.filter { $0.offers[chain.id]?.availableOnline == true }.count
            return VerdictResult.ChainRow(chain: chain, total: total, status: CatalogueRules.status(fetchedAt: chain.fetchedAt, now: now), distanceMeters: app.stores.distanceMeters(to: chain.id, manual: settings.manualStores), store: app.stores.chosenStore(for: chain.id, manual: settings.manualStores), onlineCount: onlineCount)
        }
        .sorted { lhs, rhs in
            // Recommended first, then priced totals ascending, then the rest alphabetically.
            if lhs.total.isRecommended != rhs.total.isRecommended { return lhs.total.isRecommended }
            switch (lhs.total.totalCents, rhs.total.totalCents) {
            case let (l?, r?): return l != r ? l < r : lhs.chain.name < rhs.chain.name
            case (nil, _?): return false
            case (_?, nil): return true
            default: return lhs.chain.name < rhs.chain.name
            }
        }
        return VerdictResult(decision: decision, input: input, list: list, listUpdatedAt: list.updatedAt, usual: usual, chains: chainRows, items: itemRows, priceDate: app.catalogue.priceDate, thresholdCents: settings.thresholdCents)
    }

    /// Full = exact at every store with prices; half = a substitute somewhere, or missing at one store;
    /// empty = missing at the usual store or at two or more stores (the wireframe's "not comparable").
    static func dot(for item: ListItem, offers: [String: Product], dataChains: [Chain], usual: String) -> MatchDotState {
        let missing = dataChains.filter { offers[$0.id] == nil }
        if offers[usual] == nil && !dataChains.isEmpty { return .none }
        if missing.count >= 2 { return .none }
        let substitute = offers.values.contains { $0.tier.isSubstitute }
        if substitute || missing.count == 1 { return .substitute }
        return .exact
    }

    /// Records the verdict on the list and returns a FollowedVerdict ready to follow.
    static func makeFollowed(_ result: VerdictResult) -> FollowedVerdict {
        let verdict = FollowedVerdict(listID: result.list.id, listName: result.list.name)
        verdict.verdictKind = result.decision.verdict.rawValue
        verdict.recommendedChainIDs = result.decision.recommended?.chains ?? [result.usual.id]
        verdict.recommendedStoreName = result.recommendedChains.isEmpty ? result.usual.name : result.recommendedChains.map(\.name).joined(separator: " + ")
        verdict.usualChainID = result.usual.id
        verdict.usualStoreName = result.usual.name
        verdict.totalRecommendedCents = result.decision.recommended?.totalCents ?? 0
        verdict.totalUsualCents = result.decision.strategies.first { $0.kind == .usual }?.totalCents ?? 0
        verdict.savingCents = result.decision.savingCents
        verdict.extraDistanceMeters = result.decision.recommended?.extraDistanceMeters
        verdict.itemCount = result.decision.itemCount
        verdict.comparableCount = result.decision.comparableItemCount
        if let single = result.decision.strategies.first(where: { $0.kind == .single }) ?? result.decision.strategies.first(where: { $0.kind == .usual }) {
            verdict.cheapestChainID = single.chains.first
            verdict.cheapestStoreName = single.chains.first.map { result.name($0) }
            verdict.cheapestSavingCents = single.savingCents
        }
        return verdict
    }
}
