// Compare per store (wireframe 8): for the reader who wants the table.
// Partial totals are marked, missing chains say why, distance sits next to the price.
import LoontDecision
import SwiftUI

struct CompareScreen: View {
    let listID: UUID
    @Environment(AppModel.self) private var app
    @Environment(ListStore.self) private var listStore
    @Environment(CatalogueManager.self) private var catalogue
    @Environment(VerdictSession.self) private var session
    @State private var mode: Mode = .all

    enum Mode: Hashable { case all, full }

    var body: some View {
        if let list = listStore.list(id: listID), let result = session.result(for: list, app: app) {
            content(result)
        } else {
            ContentUnavailableView("No prices to compare", systemImage: "chart.bar")
        }
    }

    @ViewBuilder
    private func content(_ result: VerdictResult) -> some View {
        let entries = result.chains.compactMap { row -> StoreBarEntry? in
            let noPrices = row.status == .noData
            if mode == .full, row.total.partial || row.total.totalCents == nil { return nil }
            let matched = String(localized: "\(row.total.matchedCount) of \(row.total.itemCount)")
            var notes: [String] = []
            if row.chain.sellsOnline, row.onlineCount < row.total.matchedCount, row.onlineCount > 0 { notes.append(String(localized: "partly online")) }
            if row.status == .stale { notes.append(String(localized: "from \(row.chain.fetchedAt.map { EuroFormat.age($0) } ?? "")")) }
            if row.total.excluded == .tooFewComparable, row.status == .fresh { notes.append(String(localized: "too few comparable")) }
            let difference = result.difference(chainID: row.id)
            return StoreBarEntry(chainID: row.id, name: row.chain.name, totalCents: row.total.totalCents, matched: matched, note: notes.isEmpty ? nil : notes.joined(separator: " · "), distance: row.distanceMeters.map { EuroFormat.kilometres(meters: $0) }, partial: row.total.partial, isVerdict: row.total.isRecommended, isUsual: row.total.isUsual, noPricesText: noPrices ? String(localized: "no prices available") : nil, differenceCents: row.total.totalCents == nil ? nil : difference?.cents, differenceItems: difference.flatMap { $0.items < row.total.itemCount ? $0.items : nil })
        }
        ScreenScaffold {
            SegmentedControl(options: [(Mode.all, "All totals"), (Mode.full, "Full totals only")], selection: $mode)
                .accessibilityIdentifier("compare-mode")
            ChartCard(caption: Text(caption(result))) {
                StoreBars(stores: entries, usualName: result.usual.name)
            }
            NavigationLink(value: GroceriesRoute.perItem(result.list.id)) {
                HStack(spacing: 6) { Text("Per item"); Image(systemName: "chevron.right").font(.system(size: 13, weight: .bold)) }
            }
            .buttonStyle(LoontButtonStyle(variant: .secondary, size: .sm))
            .accessibilityIdentifier("per-item")
        }
        .navigationTitle("Per store")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Text("\(result.decision.itemCount) items").loontText(.footnote).foregroundStyle(LoontColor.textMuted)
            }
        }
    }

    private func caption(_ result: VerdictResult) -> String {
        var parts: [String] = []
        if result.chains.contains(where: { $0.total.partial && $0.total.totalCents != nil }) {
            parts.append(String(localized: "* incomplete: not every item comparable."))
        }
        if let date = result.priceDate {
            var sentence = String(localized: "Prices from \(EuroFormat.day(date)) \(EuroFormat.clock(date))")
            let stale = result.staleChains.map { "\($0.chain.name) from \($0.chain.fetchedAt.map { EuroFormat.age($0) } ?? "")" }
            if !stale.isEmpty { sentence += "; " + stale.joined(separator: "; ") }
            parts.append(sentence + ".")
        }
        return parts.joined(separator: " ")
    }
}

/// Per item: what each line costs at the recommended store and at your usual one.
struct PerItemScreen: View {
    let listID: UUID
    @Environment(AppModel.self) private var app
    @Environment(ListStore.self) private var listStore
    @Environment(VerdictSession.self) private var session

    var body: some View {
        if let list = listStore.list(id: listID), let result = session.result(for: list, app: app) {
            let target = result.recommendedChain ?? result.usual
            ScreenScaffold {
                GroupedSection(footer: Text("Tap an item to see every store's match and the brand lock.")) {
                    ForEach(result.items) { row in
                        NavigationLink(value: GroceriesRoute.item(listID: listID, itemID: row.item.id)) {
                            ListRow(title: Text(row.item.name), subtitle: Text(subtitle(row, target: target, result: result)), chevron: true, action: {}, leading: { MatchDot(state: row.dot) }, trailing: { EmptyView() })
                                .allowsHitTesting(false)
                        }
                        .buttonStyle(RowPressStyle())
                        .accessibilityIdentifier("per-item-\(row.item.groupID)")
                    }
                }
            }
            .navigationTitle("Per item")
            .navigationBarTitleDisplayMode(.inline)
        } else {
            ContentUnavailableView("No prices to compare", systemImage: "chart.bar")
        }
    }

    private func subtitle(_ row: VerdictResult.ItemRow, target: Chain, result: VerdictResult) -> String {
        var parts: [String] = []
        if let offer = row.offers[target.id] {
            let excluded = row.item.brandLocked && offer.tier.isSubstitute
            parts.append(excluded ? String(localized: "\(target.name): substitute, excluded by the brand lock") : String(localized: "\(EuroFormat.string(cents: offer.priceCents)) at \(target.name)"))
        } else {
            parts.append(String(localized: "not comparable at \(target.name)"))
        }
        if target.id != result.usual.id {
            if let usual = row.offers[result.usual.id] {
                parts.append(String(localized: "\(EuroFormat.string(cents: usual.priceCents)) at \(result.usual.name)"))
            } else {
                parts.append(String(localized: "not found at \(result.usual.name)"))
            }
        }
        return parts.joined(separator: " · ")
    }
}

extension VerdictResult {
    /// This chain's total minus the usual store's, over the items both price (brand lock respected), as the engine measures a saving.
    func difference(chainID: String) -> (cents: Int, items: Int)? {
        guard chainID != usual.id else { return nil }
        var cents = 0
        var count = 0
        for row in items {
            guard let offer = row.offers[chainID], let usualOffer = row.offers[usual.id] else { continue }
            if row.item.brandLocked, offer.tier.isSubstitute || usualOffer.tier.isSubstitute { continue }
            cents += DecisionEngine.lineTotal(cents: offer.priceCents, quantityMilli: row.item.quantityMilli)
                - DecisionEngine.lineTotal(cents: usualOffer.priceCents, quantityMilli: row.item.quantityMilli)
            count += 1
        }
        return count == 0 ? nil : (cents, count)
    }
}
