// What the price data says about the shopper's own lists (PRD P0-14), all
// computed on the device from the catalogue and the lists. Nothing else.
import Foundation
import LoontDecision

struct InsightLine: Identifiable {
    var id: String
    var icon: String
    var text: AttributedString
}

struct InsightsSnapshot {
    var savedThisMonthCents: Int
    var followedThisMonth: Int
    var savedAllTimeCents: Int
    var sinceMonth: String?
    var bars: [SavingsBar]
    var weeks: [WeekTile]
    var weeklyListName: String?
    var lines: [InsightLine]
    var latest: GroceryList?
    var usualName: String
}

enum InsightsModel {
    static func build(app: AppModel, now: Date = .now, calendar: Calendar = .current) -> InsightsSnapshot {
        let store = app.listStore
        let usualName = app.usualStoreName
        let bought = store.boughtVerdicts(inMonthOf: now, calendar: calendar)
        let saved = bought.reduce(0) { $0 + $1.countedSavingCents }
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_GB")
        formatter.dateFormat = "d MMM"
        let bars = bought.filter { $0.countedSavingCents > 0 }.map { SavingsBar(label: formatter.string(from: $0.boughtAt ?? $0.decidedAt), cents: $0.countedSavingCents) }

        let all = store.followedVerdicts()
        let sinceFormatter = DateFormatter()
        sinceFormatter.locale = Locale(identifier: "en_GB")
        sinceFormatter.dateFormat = "MMMM"
        let since = all.map(\.decidedAt).min().map { sinceFormatter.string(from: $0) }

        // The weekly list: the list with the most verdicts; weeks come from its recorded verdicts.
        var byList: [UUID: [FollowedVerdict]] = [:]
        for verdict in all { if let id = verdict.listID { byList[id, default: []].append(verdict) } }
        let weeklyID = byList.max { $0.value.count < $1.value.count }?.key
        let weeklyVerdicts = weeklyID.flatMap { byList[$0] }?.sorted { $0.decidedAt < $1.decidedAt }.suffix(4) ?? []
        let weeks = weeklyVerdicts.map { verdict in
            WeekTile(label: formatter.string(from: verdict.decidedAt), storeName: verdict.cheapestStoreName ?? verdict.recommendedStoreName, savingCents: verdict.cheapestSavingCents)
        }
        let weeklyListName = weeklyVerdicts.first?.listName

        var lines: [InsightLine] = []
        if weeks.count >= 2, let weeklyListName {
            let counts = Dictionary(grouping: weeks, by: \.storeName).mapValues(\.count)
            if let (storeName, count) = counts.max(by: { $0.value < $1.value }), storeName != usualName {
                lines.append(InsightLine(id: "weekly", icon: "storefront", text: bold(storeName) + plain(String(localized: " was cheapest for your \(weeklyListName.lowercased()) \(count) of the last \(weeks.count) weeks."))))
            } else if let count = counts[usualName] {
                lines.append(InsightLine(id: "weekly", icon: "storefront", text: bold(usualName) + plain(String(localized: ", your usual store, was cheapest for your \(weeklyListName.lowercased()) \(count) of the last \(weeks.count) weeks."))))
            }
        }

        if let db = app.catalogue.database, let usual = app.usualChain {
            let regulars = Set(store.lists().flatMap { $0.sortedItems.map(\.groupID) })
            if !regulars.isEmpty, let products = try? db.products(groupIDs: Array(regulars)) {
                let fresh = Set(app.catalogue.freshChains.map(\.id))
                var cheapestAtUsual = 0
                var compared = 0
                var biggestGap: (group: String, cents: Int, chain: String)?
                let groups = Dictionary(grouping: products.filter { fresh.contains($0.chainID) && $0.tier.keepsBrand }, by: \.groupID)
                for (groupID, offers) in groups {
                    guard let usualOffer = offers.first(where: { $0.chainID == usual.id }), offers.count >= 2 else { continue }
                    compared += 1
                    let cheapest = offers.min { $0.priceCents < $1.priceCents }!
                    if cheapest.priceCents >= usualOffer.priceCents { cheapestAtUsual += 1 }
                    let gap = usualOffer.priceCents - cheapest.priceCents
                    if gap > 0, gap > (biggestGap?.cents ?? 0) {
                        biggestGap = (groupID, gap, cheapest.chainID)
                    }
                }
                if compared > 0 {
                    lines.append(InsightLine(id: "regulars", icon: "checkmark.seal", text: bold(usual.name) + plain(String(localized: ", your usual store, is cheapest for \(cheapestAtUsual) of your \(compared) regulars."))))
                }
                if let gap = biggestGap, let group = try? db.group(id: gap.group), let chainName = app.catalogue.chain(gap.chain)?.name {
                    lines.append(InsightLine(id: "gap", icon: "tag", text: plain(group.name.prefix(1).uppercased() + group.name.dropFirst().lowercased() + " is ") + bold(String(localized: "\(EuroFormat.string(cents: gap.cents)) cheaper")) + plain(String(localized: " at \(chainName) than at \(usual.name) this week."))))
                }
            }
        }

        let latest = store.lists().filter { $0.lastVerdictAt != nil }.max { ($0.lastVerdictAt ?? .distantPast) < ($1.lastVerdictAt ?? .distantPast) }
        return InsightsSnapshot(savedThisMonthCents: saved, followedThisMonth: bought.count, savedAllTimeCents: store.savedCentsAllTime(), sinceMonth: since, bars: bars, weeks: weeks, weeklyListName: weeklyListName, lines: lines, latest: latest, usualName: usualName)
    }

    private static func bold(_ text: String) -> AttributedString {
        var string = AttributedString(text)
        string.inlinePresentationIntent = .stronglyEmphasized
        return string
    }

    private static func plain(_ text: String) -> AttributedString { AttributedString(text) }
}
