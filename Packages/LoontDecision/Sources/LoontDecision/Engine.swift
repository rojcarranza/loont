// The verdict engine. Exhaustive search over store sets (at most 63 for six
// chains), judged against the shopper's own threshold and store limit.
//
// Rules, written down so a port can follow them (the golden cases check them):
//
// 1. A chain takes part when its prices are fresh and it covers at least
//    `minCoveragePercent` of the items. Stale and no-data chains are left out
//    and named. A chain below the coverage share is left out and named.
// 2. An item counts at a chain when the chain has an offer for it, and, with
//    the brand locked, only when the offer keeps the brand (exact or brand and
//    size). A substitute is never silent: a dropped one is reported per item.
// 3. A chain's total is the sum over the items it covers of price times
//    quantity, rounded half up to the cent per line. Fewer items than the list
//    holds makes the total partial.
// 4. A strategy is a set of one to `maxStores` participating chains. Each item
//    goes to the cheapest chain in the set that covers it. The strategy's saving
//    is measured against the usual store on the items both cover, so a store
//    that lacks an item is never credited for not selling it.
// 5. Each extra store must pay for itself. The best single store beats staying
//    only when its saving reaches the threshold. The best split of n stores
//    beats the recommendation with n - 1 stores only when it saves the
//    threshold more than that recommendation does.
// 6. Ties break on lower total, then fewer stores, then shorter extra distance
//    (unknown last), then chain ids alphabetically.
// 7. Extra distance is the sum of the distances to the strategy's stores minus
//    the distance to the usual store, never below zero, unknown when any
//    distance is unknown.
// 8. No verdict when the list is empty, when the usual chain cannot take part,
//    or when fewer than `minCoveragePercent` of the items are comparable at the
//    usual store.

public enum DecisionEngine {
    public static func decide(_ input: DecisionInput) -> Decision {
        let itemCount = input.items.count
        var reasons: [Reason] = []
        var excluded: [String: ChainExclusion] = [:]
        var participating: [String] = []
        var itemSubstituteDropped: [String: Bool] = [:]

        for item in input.items {
            itemSubstituteDropped[item.group] = false
        }

        // Rule 1 and 2: who takes part, and which offers count.
        var usable: [String: [String: Int]] = [:] // chain -> group -> unit price cents
        var pricedCount: [String: Int] = [:] // chain -> items priced there, excluded chains included
        for chain in input.chains.sorted(by: { $0.id < $1.id }) {
            switch chain.status {
            case .stale:
                excluded[chain.id] = .stale
                continue
            case .noData:
                excluded[chain.id] = .noData
                continue
            case .fresh:
                break
            }
            var prices: [String: Int] = [:]
            for item in input.items {
                guard let offer = item.offers[chain.id] else { continue }
                if item.brandLocked && !offer.tier.keepsBrand {
                    itemSubstituteDropped[item.group] = true
                    continue
                }
                prices[item.group] = offer.priceCents
            }
            pricedCount[chain.id] = prices.count
            if itemCount > 0 && !meetsCoverage(prices.count, of: itemCount, percent: input.minCoveragePercent) {
                excluded[chain.id] = .tooFewComparable
                continue
            }
            usable[chain.id] = prices
            participating.append(chain.id)
        }
        if excluded.values.contains(.stale) { reasons.append(.chainStale) }
        if excluded.values.contains(.noData) { reasons.append(.chainNoData) }
        if excluded.values.contains(.tooFewComparable) { reasons.append(.chainTooFewComparable) }
        if itemSubstituteDropped.values.contains(true) { reasons.append(.substituteExcludedByBrandLock) }

        let distances: [String: Int?] = Dictionary(uniqueKeysWithValues: input.chains.map { ($0.id, $0.distanceMeters) })
        let quantities: [String: Int] = Dictionary(input.items.map { ($0.group, $0.quantityMilli) }, uniquingKeysWith: { a, _ in a })

        // Rule 3: per-chain totals, for Compare per store.
        func chainTotal(_ chain: String, recommendedChains: Set<String>) -> ChainTotal {
            let prices = usable[chain]
            let matched = prices?.count ?? 0
            let total: Int? = prices.map { p in
                p.reduce(0) { $0 + lineTotal(cents: $1.value, quantityMilli: quantities[$1.key] ?? 1000) }
            }
            return ChainTotal(
                chain: chain,
                totalCents: total,
                matchedCount: matched,
                itemCount: itemCount,
                partial: prices != nil && matched < itemCount,
                excluded: excluded[chain],
                distanceMeters: distances[chain] ?? nil,
                isUsual: chain == input.usualChain,
                isRecommended: recommendedChains.contains(chain)
            )
        }

        // Rule 8: can we answer at all?
        guard itemCount > 0 else {
            reasons.append(.emptyList)
            return Decision(verdict: .noVerdict, recommended: nil, strategies: [], savingCents: 0, bestAlternative: nil, splitAdditionalSavingCents: nil,
                            chainTotals: input.chains.map { chainTotal($0.id, recommendedChains: []) }.sorted(by: { $0.chain < $1.chain }),
                            items: [], reasons: reasons, excludedChains: excluded, comparableItemCount: 0, itemCount: 0)
        }
        guard let usualPrices = usable[input.usualChain] else {
            reasons.append(excluded[input.usualChain] == .tooFewComparable ? .tooFewComparableItems : .usualChainUnavailable)
            return Decision(verdict: .noVerdict, recommended: nil, strategies: [], savingCents: 0, bestAlternative: nil, splitAdditionalSavingCents: nil,
                            chainTotals: input.chains.map { chainTotal($0.id, recommendedChains: []) }.sorted(by: { $0.chain < $1.chain }),
                            items: outcomes(input.items, recommendedPrices: [:], usualPrices: [:], dropped: itemSubstituteDropped),
                            reasons: reasons, excludedChains: excluded, comparableItemCount: pricedCount[input.usualChain] ?? 0, itemCount: itemCount)
        }
        let comparableAtUsual = usualPrices.count

        // Rule 4: evaluate every set.
        struct Candidate {
            var chains: [String]
            var total: Int
            var covered: Int
            var saving: Int
            var extra: Int?
            var pricePerGroup: [String: Int]
        }
        func evaluate(_ set: [String]) -> Candidate {
            var best: [String: Int] = [:]
            for chain in set {
                for (group, price) in usable[chain] ?? [:] {
                    if let current = best[group], current <= price { continue }
                    best[group] = price
                }
            }
            let total = best.reduce(0) { $0 + lineTotal(cents: $1.value, quantityMilli: quantities[$1.key] ?? 1000) }
            var saving = 0
            for (group, price) in best {
                guard let usual = usualPrices[group] else { continue }
                let q = quantities[group] ?? 1000
                saving += lineTotal(cents: usual, quantityMilli: q) - lineTotal(cents: price, quantityMilli: q)
            }
            // Rule 7.
            var extra: Int? = 0
            if let usualDistance = distances[input.usualChain] ?? nil {
                var sum = 0
                for chain in set {
                    guard let d = distances[chain] ?? nil else { extra = nil; break }
                    sum += d
                }
                if extra != nil { extra = max(0, sum - usualDistance) }
            } else {
                extra = nil
            }
            return Candidate(chains: set.sorted(), total: total, covered: best.count, saving: saving, extra: extra, pricePerGroup: best)
        }
        // Rule 6.
        func better(_ a: Candidate, than b: Candidate) -> Bool {
            if a.saving != b.saving { return a.saving > b.saving }
            if a.total != b.total { return a.total < b.total }
            if a.chains.count != b.chains.count { return a.chains.count < b.chains.count }
            switch (a.extra, b.extra) {
            case let (x?, y?) where x != y: return x < y
            case (.some, .none): return true
            case (.none, .some): return false
            default: break
            }
            return a.chains.lexicographicallyPrecedes(b.chains)
        }

        let others = participating.filter { $0 != input.usualChain }
        let usualCandidate = evaluate([input.usualChain])
        var bestBySize: [Int: Candidate] = [:]
        let maxStores = max(1, min(3, input.maxStores))
        for size in 1...maxStores {
            var best: Candidate?
            for set in combinations(of: participating, size: size) {
                if size == 1 && set[0] == input.usualChain { continue }
                let c = evaluate(set)
                if best == nil || better(c, than: best!) { best = c }
            }
            if let best { bestBySize[size] = best }
        }
        _ = others

        // Rule 5: each extra store must pay for itself.
        var recommended = usualCandidate
        var recommendedKind: StrategyKind = .usual
        var verdict: Verdict = .stay
        var splitAdditional: Int?
        if let single = bestBySize[1] {
            if single.saving >= input.thresholdCents && single.saving > 0 {
                recommended = single
                recommendedKind = .single
                verdict = .go
                reasons.append(.savingMeetsThreshold)
            } else if single.saving > 0 {
                reasons.append(.savingUnderThreshold)
            } else {
                reasons.append(.usualIsCheapest)
            }
        } else {
            reasons.append(.usualIsCheapest)
        }
        if maxStores >= 2 {
            for size in 2...maxStores {
                guard let split = bestBySize[size] else { break }
                let additional = split.saving - recommended.saving
                if size == 2 { splitAdditional = additional }
                if additional >= input.thresholdCents && additional > 0 {
                    recommended = split
                    recommendedKind = .split
                    verdict = .go
                    if !reasons.contains(.splitSavesMore) { reasons.append(.splitSavesMore) }
                } else if additional > 0 {
                    if !reasons.contains(.splitUnderThreshold) { reasons.append(.splitUnderThreshold) }
                    break
                } else {
                    break
                }
            }
        }

        func strategy(_ c: Candidate, kind: StrategyKind, recommended isRec: Bool) -> Strategy {
            Strategy(kind: kind, chains: c.chains, totalCents: c.total, coveredItemCount: c.covered, savingCents: c.saving, extraDistanceMeters: c.extra, recommended: isRec)
        }
        var strategies: [Strategy] = []
        if let single = bestBySize[1] {
            strategies.append(strategy(single, kind: .single, recommended: recommendedKind == .single))
        }
        strategies.append(strategy(usualCandidate, kind: .usual, recommended: recommendedKind == .usual))
        if let split = bestBySize[2], maxStores >= 2 {
            let shown = recommendedKind == .split ? recommended : split
            strategies.append(strategy(shown, kind: .split, recommended: recommendedKind == .split))
        }

        let recommendedSet = Set(recommended.chains)
        return Decision(
            verdict: verdict,
            recommended: strategy(recommended, kind: recommendedKind, recommended: true),
            strategies: strategies,
            savingCents: verdict == .go ? recommended.saving : 0,
            bestAlternative: bestBySize[1].map { strategy($0, kind: .single, recommended: recommendedKind == .single) },
            splitAdditionalSavingCents: splitAdditional,
            chainTotals: input.chains.map { chainTotal($0.id, recommendedChains: recommendedSet) }.sorted(by: { $0.chain < $1.chain }),
            items: outcomes(input.items, recommendedPrices: recommended.pricePerGroup, usualPrices: usualPrices, dropped: itemSubstituteDropped),
            reasons: reasons,
            excludedChains: excluded,
            comparableItemCount: comparableAtUsual,
            itemCount: itemCount
        )
    }

    /// Price times quantity in thousandths, rounded half up to the cent.
    public static func lineTotal(cents: Int, quantityMilli: Int) -> Int {
        let product = cents * quantityMilli
        return (product + 500) / 1000
    }

    static func meetsCoverage(_ covered: Int, of total: Int, percent: Int) -> Bool {
        guard total > 0 else { return true }
        return covered * 100 >= total * percent
    }

    static func outcomes(_ items: [ItemInput], recommendedPrices: [String: Int], usualPrices: [String: Int], dropped: [String: Bool]) -> [ItemOutcome] {
        items.map { item in
            let rec = recommendedPrices[item.group]
            let usual = usualPrices[item.group]
            return ItemOutcome(
                group: item.group,
                comparableAtRecommended: rec != nil,
                cheaperAtRecommended: rec != nil && usual != nil && rec! < usual!,
                substituteExcludedByBrandLock: dropped[item.group] ?? false
            )
        }
    }

    /// All subsets of `elements` with `size` members, in input order.
    static func combinations(of elements: [String], size: Int) -> [[String]] {
        guard size > 0, size <= elements.count else { return [] }
        if size == 1 { return elements.map { [$0] } }
        var result: [[String]] = []
        for (index, head) in elements.enumerated() {
            let rest = Array(elements[(index + 1)...])
            for tail in combinations(of: rest, size: size - 1) {
                result.append([head] + tail)
            }
        }
        return result
    }
}
