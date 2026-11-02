// The item (wireframe 9): what was matched at each chain, how sure we are,
// unit price, and the brand lock. A substitute is never silent.
import LoontDecision
import SwiftUI

struct ItemScreen: View {
    let listID: UUID
    let itemID: UUID
    @Environment(AppModel.self) private var app
    @Environment(ListStore.self) private var listStore
    @Environment(CatalogueManager.self) private var catalogue
    @Environment(VerdictSession.self) private var session
    @Environment(\.dismiss) private var dismiss
    @State private var choosing = false

    var body: some View {
        if let list = listStore.list(id: listID), let item = list.sortedItems.first(where: { $0.id == itemID }) {
            content(list: list, item: item)
        } else {
            ContentUnavailableView("This item was removed", systemImage: "basket")
        }
    }

    @ViewBuilder
    private func content(list: GroceryList, item: ListItem) -> some View {
        let result = session.result(for: list, app: app)
        let row = result?.items.first { $0.id == item.id }
        let chains = orderedChains(result)
        ScreenScaffold {
            GroupedSection(footer: Text(item.brandName == nil ? "This product has no brand to lock: every chain's own version counts." : "With the lock on, substitutes are left out of every total.")) {
                ListRow(icon: "lock", title: Text(item.brandName.map { String(localized: "This brand only (\($0))") } ?? String(localized: "This brand only")), chevron: false, disabled: item.brandName == nil) {
                    Toggle("This brand only", isOn: Binding(get: { item.brandLocked }, set: { listStore.setBrandLock(item, locked: $0) }))
                        .labelsHidden()
                        .tint(LoontColor.brand)
                        .disabled(item.brandName == nil)
                        .accessibilityIdentifier("brand-lock")
                }
            }

            GroupedSection(header: "Match per store", footer: Text(confidence(row, chains: chains))) {
                ForEach(chains) { chain in
                    matchRow(chain: chain, product: row?.offers[chain.id], locked: item.brandLocked)
                }
            }
        } footer: {
            PrimaryFooter {
                HStack(spacing: 10) {
                    LoontButton(title: "Choose another product", variant: .secondary, size: .md, block: true) { choosing = true }
                        .accessibilityIdentifier("choose-another")
                    LoontButton(title: "Remove", icon: "trash", variant: .danger, size: .md) {
                        listStore.remove(item)
                        dismiss()
                    }
                    .accessibilityIdentifier("remove-item")
                }
            }
        }
        .navigationTitle(item.name)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $choosing) {
            NavigationStack {
                ChooseProductSheet(current: item.groupID) { group in
                    listStore.replaceGroup(of: item, with: group, brandName: group.brand)
                    choosing = false
                }
            }
        }
    }

    private func orderedChains(_ result: VerdictResult?) -> [Chain] {
        let chains = catalogue.chains.filter { catalogue.status(of: $0) != .noData }
        let usual = app.settings.usualChainID
        return chains.sorted { lhs, rhs in
            if (lhs.id == usual) != (rhs.id == usual) { return lhs.id == usual }
            return lhs.name < rhs.name
        }
    }

    @ViewBuilder
    private func matchRow(chain: Chain, product: Product?, locked: Bool) -> some View {
        let excluded = locked && (product?.tier.isSubstitute ?? false)
        HStack(alignment: .top, spacing: 14) {
            VStack(alignment: .leading, spacing: 4) {
                Text(chain.name).loontText(.body).fontWeight(.semibold).foregroundStyle(product == nil ? LoontColor.textMuted : LoontColor.textStrong)
                HStack(spacing: 6) {
                    if let product {
                        Text(product.name).loontText(.footnote).foregroundStyle(LoontColor.textMuted).lineLimit(2)
                        tierPill(product.tier)
                    } else {
                        Text("not found").loontText(.footnote).foregroundStyle(LoontColor.textMuted)
                        Pill("not comparable", tone: .danger, small: true)
                    }
                }
                if excluded {
                    Text("excluded by the brand lock").loontText(.footnote).foregroundStyle(LoontColor.textMuted)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if let product {
                VStack(alignment: .trailing, spacing: 2) {
                    Text(EuroFormat.string(cents: product.priceCents))
                        .font(.system(size: 18, weight: .bold))
                        .monospacedDigit()
                        .strikethrough(excluded)
                        .foregroundStyle(LoontColor.textStrong)
                    if let unit = EuroFormat.unitPrice(cents: product.priceCents, amount: product.sizeAmount, unit: product.sizeUnit) {
                        Text(unit).loontText(.footnote).foregroundStyle(LoontColor.textMuted)
                    }
                }
                .opacity(excluded ? 0.45 : 1)
            } else {
                Text("—").foregroundStyle(LoontColor.textFaint)
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal, LoontSpace.rowPaddingX)
        .frame(minHeight: LoontSpace.rowMinHeight)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("match-\(chain.id)")
    }

    @ViewBuilder
    private func tierPill(_ tier: MatchTier) -> some View {
        switch tier {
        case .exact: Pill("exact", tone: .brand, small: true)
        case .brandSize: Pill("same brand", tone: .brand, small: true)
        case .houseBrandSubstitute, .categoryGeneric: Pill("substitute", tone: .info, small: true)
        }
    }

    private func confidence(_ row: VerdictResult.ItemRow?, chains: [Chain]) -> String {
        var parts: [String] = []
        if let row {
            let exact = chains.filter { row.offers[$0.id]?.tier == .exact }.map(\.name)
            if !exact.isEmpty {
                parts.append(String(localized: "Confidence: high at \(exact.joined(separator: ", ")) (same barcode)."))
            }
            let substitutes = chains.filter { row.offers[$0.id]?.tier.isSubstitute == true }.map(\.name)
            if !substitutes.isEmpty {
                parts.append(String(localized: "Substitute at \(substitutes.joined(separator: ", "))."))
            }
        }
        if let date = catalogue.priceDate {
            parts.append(String(localized: "Prices from \(EuroFormat.day(date)) \(EuroFormat.clock(date))."))
        }
        return parts.joined(separator: " ")
    }
}

/// Pick another product group for this list line.
struct ChooseProductSheet: View {
    let current: String
    var onPick: (ProductGroup) -> Void
    @Environment(CatalogueManager.self) private var catalogue
    @Environment(\.dismiss) private var dismiss
    @State private var query = ""
    @FocusState private var focused: Bool

    var body: some View {
        let groups = (try? catalogue.database?.searchGroups(query, limit: 60)) ?? []
        ScreenScaffold {
            SearchField(text: $query, isFocused: $focused)
            GroupedSection {
                ForEach(groups) { group in
                    ListRow(title: Text(group.name), subtitle: Text(group.hint ?? ""), chevron: false, action: { onPick(group) }) {
                        if group.id == current { Pill("current", tone: .outline, small: true) }
                    }
                    .accessibilityIdentifier("choose-\(group.id)")
                }
            }
        }
        .navigationTitle("Choose another product")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } } }
        .onAppear { focused = true }
    }
}
