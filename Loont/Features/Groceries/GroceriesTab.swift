// Groceries (wireframe 3) and everything reached from it: the list, the
// verdict, compare per store, the item match and buying. One navigation
// stack on iPhone; on iPad the lists sit in a sidebar and the stack in the detail.
import SwiftUI

enum GroceriesRoute: Hashable {
    case list(UUID)
    case verdict(UUID)
    case compare(UUID)
    case perItem(UUID)
    case item(listID: UUID, itemID: UUID)
    case buy(listID: UUID)
    case checklist(listID: UUID)
}

/// The verdict results of this session, shared by the verdict, compare, item and buy screens.
@Observable
final class VerdictSession {
    var results: [UUID: VerdictResult] = [:]
    var followed: [UUID: FollowedVerdict] = [:]

    func result(for list: GroceryList, app: AppModel, rebuild: Bool = false) -> VerdictResult? {
        if !rebuild, let result = results[list.id], result.listUpdatedAt == list.updatedAt, result.thresholdCents == app.settings.thresholdCents, result.input.maxStores == app.settings.maxStores {
            return result
        }
        let result = VerdictBuilder.build(list: list, app: app)
        results[list.id] = result
        return result
    }
}

struct GroceriesTab: View {
    @Environment(AppModel.self) private var app
    @Environment(ListStore.self) private var listStore
    @Environment(\.horizontalSizeClass) private var sizeClass
    @State private var path: [GroceriesRoute] = []
    @State private var session = VerdictSession()
    @State private var selectedListID: UUID?

    var body: some View {
        Group {
            if sizeClass == .regular {
                NavigationSplitView {
                    GroceriesScreen(selection: $selectedListID, pushesList: false)
                } detail: {
                    NavigationStack(path: $path) {
                        if let id = selectedListID, let list = listStore.list(id: id) {
                            ListScreen(listID: list.id)
                                .navigationDestination(for: GroceriesRoute.self) { destination(for: $0) }
                        } else {
                            ContentUnavailableView("Pick a list", systemImage: "basket", description: Text("Tap a list to edit it, then ask “Is it worth it?”."))
                                .background(LoontColor.bgApp)
                        }
                    }
                }
                .navigationSplitViewStyle(.balanced)
            } else {
                NavigationStack(path: $path) {
                    GroceriesScreen(selection: $selectedListID, pushesList: true)
                        .navigationDestination(for: GroceriesRoute.self) { destination(for: $0) }
                }
            }
        }
        .environment(session)
        .onChange(of: selectedListID) { _, id in
            if sizeClass != .regular, let id { path = [.list(id)] }
            if sizeClass == .regular { path = [] }
        }
        .onChange(of: app.groceriesResetToken) { _, _ in
            path = []
            if sizeClass != .regular { selectedListID = nil }
        }
        .onChange(of: app.pendingPush) { _, route in
            guard let route else { return }
            path.append(route)
            app.pendingPush = nil
        }
        .onChange(of: app.pendingVerdictListID) { _, id in
            guard let id else { return }
            selectedListID = id
            path = sizeClass == .regular ? [.verdict(id)] : [.list(id), .verdict(id)]
            app.pendingVerdictListID = nil
        }
        .onAppear {
            if let id = app.pendingVerdictListID {
                selectedListID = id
                path = sizeClass == .regular ? [.verdict(id)] : [.list(id), .verdict(id)]
                app.pendingVerdictListID = nil
            }
        }
    }

    @ViewBuilder
    private func destination(for route: GroceriesRoute) -> some View {
        switch route {
        case .list(let id): ListScreen(listID: id)
        case .verdict(let id): VerdictScreen(listID: id)
        case .compare(let id): CompareScreen(listID: id)
        case .perItem(let id): PerItemScreen(listID: id)
        case .item(let listID, let itemID): ItemScreen(listID: listID, itemID: itemID)
        case .buy(let listID): BuyScreen(listID: listID)
        case .checklist(let listID): ChecklistScreen(listID: listID)
        }
    }
}

extension AppModel {
    /// Insights asks the Groceries tab to open a list's verdict.
    func openVerdict(listID: UUID) {
        pendingVerdictListID = listID
        selectedTab = .groceries
    }
}

struct GroceriesScreen: View {
    @Environment(AppModel.self) private var app
    @Environment(ListStore.self) private var listStore
    @Binding var selection: UUID?
    var pushesList: Bool
    @State private var newListName = ""
    @State private var askingName = false
    @State private var renaming: GroceryList?
    @State private var renameText = ""

    var body: some View {
        let lists = listStore.lists()
        ScreenScaffold {
            LargeTitleHeader(title: "Groceries", stacked: !pushesList) {
                LoontButton(title: "New list", icon: "plus", variant: .tonal, size: .sm) {
                    newListName = ""
                    askingName = true
                }
                .accessibilityIdentifier("new-list")
            }
            GroupedSection(footer: Text("Tap a list to edit it, then ask “Is it worth it?”.")) {
                if lists.isEmpty {
                    ListRow(icon: "basket", title: Text("No lists yet"), subtitle: Text("Tap New list to start your weekly shop."), chevron: false)
                }
                ForEach(lists) { list in
                    ListRow(title: Text(list.name), subtitle: Text(subtitle(list)), chevron: true, action: { selection = list.id }) {
                        trailing(list)
                    }
                    .accessibilityIdentifier("list-row-\(list.name)")
                    .contextMenu {
                        Button { reuse(list) } label: { Label("Reuse as a new list", systemImage: "arrow.counterclockwise") }
                        Button { renameText = list.name; renaming = list } label: { Label("Rename", systemImage: "pencil") }
                        Button(role: .destructive) { listStore.delete(list) } label: { Label("Delete", systemImage: "trash") }
                    }
                }
            }
        }
        .navigationTitle("Groceries")
        .toolbar(.hidden, for: .navigationBar)
        .alert("New list", isPresented: $askingName) {
            TextField("Name, e.g. Weekly groceries", text: $newListName)
                .accessibilityIdentifier("new-list-name")
            Button("Create") {
                let name = newListName.trimmingCharacters(in: .whitespaces)
                let list = listStore.createList(name: name.isEmpty ? String(localized: "Weekly groceries") : name)
                selection = list.id
            }
            Button("Cancel", role: .cancel) {}
        } message: {
            Text("One list per shopping trip: the weekly shop, a monthly stock-up, a party.")
        }
        .alert("Rename list", isPresented: Binding(get: { renaming != nil }, set: { if !$0 { renaming = nil } })) {
            TextField("Name", text: $renameText)
            Button("Save") {
                if let list = renaming { listStore.rename(list, to: renameText.trimmingCharacters(in: .whitespaces)) }
                renaming = nil
            }
            Button("Cancel", role: .cancel) { renaming = nil }
        }
    }

    private func subtitle(_ list: GroceryList) -> String {
        let count = list.itemCount
        let items = count == 1 ? String(localized: "1 item") : String(localized: "\(count) items")
        return "\(items) · \(EuroFormat.day(list.updatedAt))"
    }

    @ViewBuilder
    private func trailing(_ list: GroceryList) -> some View {
        if let at = list.lastVerdictAt, Date.now.timeIntervalSince(at) < 3 * 24 * 60 * 60 {
            switch list.lastVerdictKind {
            case "go": Pill(LocalizedStringKey("Worth it: \(list.lastVerdictStoreName ?? "")"), tone: .yes, small: true)
            case "stay": Pill("Not worth it", tone: .no, small: true)
            default: Pill("No verdict", tone: .neutral, small: true)
            }
        } else if Date.now.timeIntervalSince(list.updatedAt) > 3 * 24 * 60 * 60 {
            Button { reuse(list) } label: {
                Pill("Reuse", tone: .neutral, small: true)
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("reuse-\(list.name)")
        }
    }

    private func reuse(_ list: GroceryList) {
        let copy = listStore.duplicate(list)
        selection = copy.id
    }
}
