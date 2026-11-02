// Buy at the chosen store (wireframe 7): in the store with directions and a
// tick-off checklist that works offline, or online at the chain's own shop
// with your list handed over. Loont never takes a payment or stores a card.
import MapKit
import SwiftUI

struct BuyScreen: View {
    let listID: UUID
    @Environment(AppModel.self) private var app
    @Environment(ListStore.self) private var listStore
    @Environment(VerdictSession.self) private var session
    @Environment(\.openURL) private var openURL
    @State private var copied = false

    var body: some View {
        if let list = listStore.list(id: listID), let result = session.result(for: list, app: app) {
            content(list: list, result: result)
        } else {
            ContentUnavailableView("Nothing to buy yet", systemImage: "cart")
        }
    }

    private func chains(_ result: VerdictResult) -> [Chain] {
        result.isWorthIt ? result.recommendedChains : [result.usual]
    }

    @ViewBuilder
    private func content(list: GroceryList, result: VerdictResult) -> some View {
        let chains = chains(result)
        let names = chains.map(\.name).joined(separator: String(localized: " and "))
        let counts = result.isWorthIt
        let assignment = result.assignment(for: chains)
        ScreenScaffold {
            MutedText(text: Text(intro(list: list, result: result, counts: counts)))

            ForEach(chains) { chain in
                let row = result.row(chain.id)
                GroupedSection(header: chains.count > 1 ? LocalizedStringKey("In the store · \(chain.name)") : "In the store", footer: Text("Tick items off in the aisle; works without reception.")) {
                    if let store = row?.store {
                        ListRow(icon: "storefront", title: Text("\(chain.name) \(store.address.split(separator: ",").first.map(String.init) ?? store.name)"), subtitle: Text(row?.distanceMeters.map { EuroFormat.kilometres(meters: $0) } ?? store.address), chevron: false)
                    } else {
                        ListRow(icon: "storefront", title: Text("No \(chain.name) store found near you"), subtitle: Text("Set where you leave from in Settings."), chevron: false)
                    }
                    VStack(spacing: 10) {
                        LoontButton(title: "Open in Maps", icon: "mappin.and.ellipse", variant: .secondary, size: .md, block: true) {
                            openInMaps(chain: chain, store: row?.store)
                        }
                        .disabled(row?.store == nil)
                        NavigationLink(value: GroceriesRoute.checklist(listID: list.id)) {
                            HStack(spacing: 8) { Image(systemName: "checklist").font(.system(size: 18, weight: .semibold)); Text("Start checklist") }
                        }
                        .buttonStyle(LoontButtonStyle(variant: .primary, size: .md, block: true))
                        .accessibilityIdentifier("start-checklist")
                    }
                    .padding(.horizontal, LoontSpace.rowPaddingX)
                    .padding(.top, 4)
                    .padding(.bottom, 16)
                }
            }

            ForEach(chains) { chain in
                onlineSection(chain: chain, result: result, items: assignment[chain.id] ?? result.items)
            }

            Text("Loont never takes a payment or stores a card.")
                .loontText(.footnote)
                .foregroundStyle(LoontColor.textMuted)
                .padding(.horizontal, 4)
        } footer: {
            PrimaryFooter(note: counts ? LocalizedStringKey("Counts \(EuroFormat.string(cents: result.decision.savingCents)) in Insights") : "Does not count as a saving in Insights") {
                LoontButton(title: LocalizedStringKey("Done, I bought at \(names)"), icon: "checkmark", block: true) {
                    done(list: list, result: result, chains: chains)
                }
                .accessibilityIdentifier("buy-done")
            }
        }
        .navigationTitle(LocalizedStringKey("Buy at \(names)"))
        .navigationBarTitleDisplayMode(.inline)
    }

    private func intro(list: GroceryList, result: VerdictResult, counts: Bool) -> String {
        let items = String(localized: "\(result.decision.itemCount) items")
        var text = "\(list.name) · \(items)"
        if counts {
            text += String(localized: " · you save \(EuroFormat.string(cents: result.decision.savingCents)) compared with \(result.usual.name)")
        }
        return text
    }

    @ViewBuilder
    private func onlineSection(chain: Chain, result: VerdictResult, items: [VerdictResult.ItemRow]) -> some View {
        let online = items.filter { $0.offers[chain.id]?.availableOnline == true }
        let notOnline = items.filter { $0.offers[chain.id] != nil && $0.offers[chain.id]?.availableOnline != true }.map { $0.item.name.lowercased() }
        let header: LocalizedStringKey = result.recommendedChains.count > 1 ? LocalizedStringKey("Online · \(chain.name)") : "Online"
        if chain.sellsOnline {
            GroupedSection(header: header, footer: Text(onlineFooter(chain: chain, notOnline: notOnline))) {
                ListRow(icon: "globe", tone: .neutral, title: Text(chain.host), subtitle: Text("\(online.count) of \(items.count) items available online · \(chain.onlineNote ?? String(localized: "delivery or pick-up"))"), chevron: false)
                VStack(spacing: 8) {
                    LoontButton(title: LocalizedStringKey("Open \(chain.host) with my list"), trailingIcon: "arrow.up.right", variant: .tonal, size: .md, block: true) {
                        handOff(chain: chain, items: online)
                    }
                    .accessibilityIdentifier("open-shop-\(chain.id)")
                    if copied {
                        Text("Your list is on the clipboard: paste it in the shop's search.")
                            .loontText(.footnote).foregroundStyle(LoontColor.textMuted)
                    }
                }
                .padding(.horizontal, LoontSpace.rowPaddingX)
                .padding(.top, 4)
                .padding(.bottom, 16)
            }
        } else {
            GroupedSection(header: header) {
                ListRow(icon: "globe", tone: .neutral, title: Text("\(chain.name) does not sell groceries online"), subtitle: Text("Buy in the store."), chevron: false)
            }
        }
    }

    private func onlineFooter(chain: Chain, notOnline: [String]) -> String {
        var text = String(localized: "Opens \(chain.name)’s own shop; you pay there.")
        if !notOnline.isEmpty {
            let list = notOnline.count <= 3 ? notOnline.joined(separator: String(localized: " and ")) : String(localized: "\(notOnline.count) items")
            text += " " + String(localized: "\(list.prefix(1).uppercased() + list.dropFirst()) \(notOnline.count == 1 ? "is" : "are") not sold online at \(chain.name): buy those in store.")
        }
        return text
    }

    private func openInMaps(chain: Chain, store: StoreLocation?) {
        guard let store else { return }
        let item = MKMapItem(placemark: MKPlacemark(coordinate: store.coordinate))
        item.name = "\(chain.name) \(store.address)"
        item.openInMaps(launchOptions: [MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeDefault])
    }

    /// Hand-off: copy the list with product links to the clipboard and open the chain's shop.
    private func handOff(chain: Chain, items: [VerdictResult.ItemRow]) {
        let lines = items.map { row -> String in
            let name = row.offers[chain.id]?.name ?? row.item.name
            let quantity = EuroFormat.quantity(milli: row.item.quantityMilli, unit: row.item.unit)
            if let link = row.offers[chain.id]?.productURL { return "\(quantity) \(name) — \(link)" }
            return "\(quantity) \(name)"
        }
        UIPasteboard.general.string = lines.joined(separator: "\n")
        copied = true
        let first = items.first?.offers[chain.id]?.productURL
        if let target = URL(string: first ?? chain.shopURL ?? "https://\(chain.host)") {
            openURL(target)
        }
    }

    private func done(list: GroceryList, result: VerdictResult, chains: [Chain]) {
        let verdict = session.followed[list.id] ?? listStore.follow(VerdictBuilder.makeFollowed(result))
        listStore.markBought(verdict, chainID: chains.first?.id ?? result.usual.id)
        session.followed[list.id] = nil
        app.finishBuying()
    }
}

extension VerdictResult {
    /// For a split, every item goes to the chain in the set where it is cheapest; for one store, everything.
    func assignment(for chains: [Chain]) -> [String: [ItemRow]] {
        var result: [String: [ItemRow]] = [:]
        for row in items {
            let candidates = chains.compactMap { chain -> (String, Int)? in
                guard let offer = row.offers[chain.id] else { return nil }
                if row.item.brandLocked, offer.tier.isSubstitute { return nil }
                return (chain.id, offer.priceCents)
            }
            let target = candidates.min { $0.1 < $1.1 }?.0 ?? chains.first?.id ?? ""
            result[target, default: []].append(row)
        }
        return result
    }
}

/// Tick items off in the aisle; works without reception.
struct ChecklistScreen: View {
    let listID: UUID
    @Environment(AppModel.self) private var app
    @Environment(ListStore.self) private var listStore
    @Environment(VerdictSession.self) private var session
    @Environment(\.dismiss) private var dismiss
    @State private var ticks: Set<UUID> = []

    var body: some View {
        if let list = listStore.list(id: listID) {
            let result = session.result(for: list, app: app)
            let chains = result.map { $0.isWorthIt ? $0.recommendedChains : [$0.usual] } ?? []
            let assignment = result?.assignment(for: chains) ?? [:]
            let items = list.sortedItems
            ScreenScaffold {
                if chains.count > 1, let result {
                    ForEach(chains) { chain in
                        GroupedSection(header: LocalizedStringKey("At \(chain.name)"), footer: Text("Works without reception.")) {
                            ForEach((assignment[chain.id] ?? []).map(\.item)) { item in
                                checkRow(item)
                            }
                        }
                    }
                    let _ = result
                } else {
                    GroupedSection(footer: Text("Works without reception.")) {
                        ForEach(items) { item in checkRow(item) }
                    }
                }
            } footer: {
                PrimaryFooter {
                    LoontButton(title: "Back to Buy", variant: .tonal, block: true) { dismiss() }
                        .accessibilityIdentifier("back-to-buy")
                }
            }
            .navigationTitle("Checklist")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Pill(LocalizedStringKey("\(ticks.count) of \(items.count)"), tone: .brand, small: true)
                        .accessibilityIdentifier("checklist-progress")
                }
            }
        } else {
            ContentUnavailableView("This list was deleted", systemImage: "basket")
        }
    }

    private func checkRow(_ item: ListItem) -> some View {
        CheckRow(label: Text(item.name), detail: Text(EuroFormat.quantity(milli: item.quantityMilli, unit: item.unit)), checked: Binding(
            get: { ticks.contains(item.id) },
            set: { on in if on { ticks.insert(item.id) } else { ticks.remove(item.id) } }
        ))
        .accessibilityIdentifier("check-\(item.groupID)")
    }
}
