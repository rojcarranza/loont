// The list (wireframe 4): search, quantity, and a match dot per item. Lock a
// brand from the item. Product names stay as the chains sell them (Dutch),
// with an English hint where it helps.
import SwiftUI
import UniformTypeIdentifiers

struct ListScreen: View {
    let listID: UUID
    @Environment(AppModel.self) private var app
    @Environment(ListStore.self) private var listStore
    @Environment(CatalogueManager.self) private var catalogue
    @Environment(VerdictSession.self) private var session
    @State private var query = ""
    @State private var editing: ListItem?
    @FocusState private var searchFocused: Bool

    var body: some View {
        if let list = listStore.list(id: listID) {
            content(list)
        } else {
            ContentUnavailableView("This list was deleted", systemImage: "basket")
        }
    }

    @ViewBuilder
    private func content(_ list: GroceryList) -> some View {
        let result = session.result(for: list, app: app)
        let items = list.sortedItems
        ScreenScaffold {
            SearchField(text: $query, isFocused: $searchFocused)

            if !query.trimmingCharacters(in: .whitespaces).isEmpty {
                searchResults(list)
            } else if items.isEmpty {
                NoticeCard(tone: .info, title: "An empty list", message: Text("Search a product above, e.g. semi-skimmed milk, and tap it to add it."))
            } else {
                GroupedSection(footer: Text(summary(result, count: items.count))) {
                    ForEach(items) { item in
                        let dot = result?.items.first { $0.id == item.id }?.dot ?? .none
                        ListRow(title: Text(item.name), subtitle: subtitle(for: item), chevron: false, action: { editing = item }, leading: { MatchDot(state: catalogue.hasPrices ? dot : .none) }, trailing: {
                            Text(EuroFormat.quantity(milli: item.quantityMilli, unit: item.unit))
                                .font(.system(size: 17, weight: .bold))
                                .monospacedDigit()
                                .foregroundStyle(LoontColor.textStrong)
                                .padding(.vertical, 6).padding(.horizontal, 12)
                                .background(LoontColor.surfaceSunken, in: Capsule())
                        })
                        .accessibilityIdentifier("item-row-\(item.groupID)")
                    }
                }
            }

            if !catalogue.hasPrices {
                NoticeCard(tone: .info, title: "No prices yet", message: Text("Your list works. For a verdict Loont needs to fetch prices once: connect to the internet."), actionLabel: catalogue.isFetching ? "Fetching…" : "Fetch now") {
                    Task { await catalogue.fetchNow() }
                }
                .accessibilityIdentifier("no-prices-notice")
            }
        } footer: {
            if !items.isEmpty {
                PrimaryFooter {
                    NavigationLink(value: GroceriesRoute.verdict(list.id)) {
                        Text("Is it worth it?")
                    }
                    .buttonStyle(LoontButtonStyle(variant: .primary, size: .lg, block: true))
                    .accessibilityIdentifier("ask-verdict")
                }
            }
        }
        .navigationTitle(list.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                if let url = ListFile.write(list) {
                    ShareLink(item: url, preview: SharePreview(list.name, image: Image(systemName: "basket"))) {
                        Image(systemName: "square.and.arrow.up")
                            .font(.system(size: 18, weight: .semibold))
                            .frame(width: 44, height: 44)
                    }
                    .accessibilityLabel(Text("Share list"))
                    .accessibilityIdentifier("share-list")
                }
            }
        }
        .sheet(item: $editing) { item in
            QuantitySheet(listID: list.id, item: item)
                .presentationDetents([.height(300)])
                .presentationDragIndicator(.visible)
        }
    }

    @ViewBuilder
    private func searchResults(_ list: GroceryList) -> some View {
        let groups = (try? catalogue.database?.searchGroups(query)) ?? []
        if !catalogue.hasPrices {
            NoticeCard(tone: .info, title: "No prices yet", message: Text("Loont needs the product catalogue to search. Fetch prices once and try again."), actionLabel: "Fetch now") {
                Task { await catalogue.fetchNow() }
            }
        } else if groups.isEmpty {
            NoticeCard(tone: .info, title: "Nothing found", message: Text("No product in the catalogue matches “\(query)”. Try another word, or the Dutch name."))
        } else {
            GroupedSection(header: "Add to list") {
                ForEach(groups) { group in
                    let onList = list.sortedItems.contains { $0.groupID == group.id }
                    ListRow(title: Text(group.name), subtitle: Text(group.hint ?? ""), chevron: false, action: {
                        listStore.addItem(to: list, group: group, brandName: group.brand)
                        query = ""
                        searchFocused = false
                    }) {
                        Image(systemName: onList ? "plus.circle.fill" : "plus.circle")
                            .font(.system(size: 24))
                            .foregroundStyle(LoontColor.brand)
                    }
                    .accessibilityIdentifier("search-result-\(group.id)")
                }
            }
        }
    }

    /// The second line of an item row: the brand lock when it is on, otherwise the Dutch hint.
    private func subtitle(for item: ListItem) -> Text? {
        if item.brandLocked {
            return Text("\(Image(systemName: "lock.fill")) brand locked")
        }
        return item.hint.map { Text($0) }
    }

    private func summary(_ result: VerdictResult?, count: Int) -> String {
        guard let result, catalogue.hasPrices else {
            return count == 1 ? String(localized: "1 item") : String(localized: "\(count) items")
        }
        let dots = result.dotCounts
        return String(localized: "\(count) items · \(dots.exact) comparable · \(dots.substitute) substitute · \(dots.none) not")
    }
}

/// Edit quantity for one item, from the list (kit Sheet).
struct QuantitySheet: View {
    let listID: UUID
    @Bindable var item: ListItem
    @Environment(ListStore.self) private var listStore
    @Environment(AppModel.self) private var app
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(item.name)
                .loontText(.title2)
                .foregroundStyle(LoontColor.textStrong)
            HStack {
                Text("Quantity").loontText(.body).foregroundStyle(LoontColor.textStrong)
                Spacer()
                QuantityStepper(valueMilli: Binding(get: { item.quantityMilli }, set: { listStore.setQuantity(item, milli: $0) }), unit: item.unit, minMilli: 0, stepMilli: item.stepMilli, onRemove: {
                    listStore.remove(item)
                    dismiss()
                }, accessibilityIdentifier: "quantity")
            }
            // A link inside a sheet cannot push on the list's stack, so the sheet closes and asks the tab to push.
            Button {
                dismiss()
                app.push(.item(listID: listID, itemID: item.id))
            } label: {
                HStack {
                    Text("Match per store, brand lock")
                    Spacer()
                    Image(systemName: "chevron.right").font(.system(size: 14, weight: .bold))
                }
            }
            .buttonStyle(LoontButtonStyle(variant: .secondary, size: .md, block: true))
            .accessibilityIdentifier("open-item")
            LoontButton(title: "Done", block: true) { dismiss() }
                .accessibilityIdentifier("quantity-done")
        }
        .padding(20)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(LoontColor.bgApp)
    }
}

/// The list file (TECH-RESEARCH §7): a small versioned JSON with group ids, names and quantities.
enum ListFile {
    nonisolated struct File: Codable {
        struct Item: Codable {
            var group: String
            var name: String
            var quantity_milli: Int
            var unit: String
            var brand_locked: Bool
        }
        var loont_list_version = 1
        var name: String
        var created_at: String
        var items: [Item]
    }

    static func write(_ list: GroceryList) -> URL? {
        let file = File(name: list.name, created_at: ISO8601DateFormatter().string(from: list.createdAt), items: list.sortedItems.map {
            File.Item(group: $0.groupID, name: $0.name, quantity_milli: $0.quantityMilli, unit: $0.unit, brand_locked: $0.brandLocked)
        })
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        guard let data = try? encoder.encode(file) else { return nil }
        let safeName = list.name.replacingOccurrences(of: "/", with: "-")
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("\(safeName).loont.json")
        try? data.write(to: url, options: .atomic)
        return url
    }
}
