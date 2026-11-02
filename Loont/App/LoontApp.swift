// Loont: is another supermarket, or an extra trip, worth it?
import SwiftData
import SwiftUI

@main
struct LoontApp: App {
    @State private var app: AppModel

    init() {
        LoontFont.registerFonts()
        LoontAppearance.apply()
        _app = State(initialValue: AppModel())
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(app)
                .environment(app.settings)
                .environment(app.catalogue)
                .environment(app.stores)
                .environment(app.listStore)
                .modelContainer(app.container)
                .tint(LoontColor.brand)
        }
    }
}

struct RootView: View {
    @Environment(AppModel.self) private var app
    @Environment(Settings.self) private var settings
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        @Bindable var app = app
        TabView(selection: $app.selectedTab) {
            InsightsTab()
                .tabItem { Label("Insights", systemImage: "chart.bar") }
                .tag(AppModel.Tab.insights)
                .accessibilityIdentifier("tab-insights")
            GroceriesTab()
                .tabItem { Label("Groceries", systemImage: "basket") }
                .tag(AppModel.Tab.groceries)
                .accessibilityIdentifier("tab-groceries")
            SettingsTab()
                .tabItem { Label("Settings", systemImage: "gearshape") }
                .tag(AppModel.Tab.settings)
                .accessibilityIdentifier("tab-settings")
        }
        .fullScreenCover(isPresented: Binding(get: { !settings.setupComplete }, set: { _ in })) {
            SetupScreen()
        }
        .task {
            await app.refreshCatalogue()
            await app.refreshStores()
        }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active {
                Task {
                    await app.refreshCatalogue()
                    await app.refreshStores()
                }
            }
        }
        .onChange(of: settings.setupComplete) { _, complete in
            if complete { Task { await app.refreshStores(force: true) } }
        }
    }
}

/// Scrolling body with the screen margin and the 24 pt gap between sections,
/// and a pinned footer for the one primary action (kit Screen.jsx).
struct ScreenScaffold<Content: View, Footer: View>: View {
    @ViewBuilder var content: Content
    @ViewBuilder var footer: Footer
    @Environment(\.horizontalSizeClass) private var sizeClass

    init(@ViewBuilder content: () -> Content, @ViewBuilder footer: () -> Footer) {
        self.content = content()
        self.footer = footer()
    }

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    content
                }
                .loontReadableWidth()
                .padding(.horizontal, LoontSpace.screenMargin(sizeClass))
                .padding(.top, 4)
                .padding(.bottom, 24)
            }
            .scrollDismissesKeyboard(.interactively)
            footer
        }
        .background(LoontColor.bgApp.ignoresSafeArea())
    }
}

extension ScreenScaffold where Footer == EmptyView {
    init(@ViewBuilder content: () -> Content) {
        self.init(content: content, footer: { EmptyView() })
    }
}

/// The six chains Loont knows, for the set-up before any catalogue is installed.
extension AppModel {
    static let defaultChains: [Chain] = [
        Chain(id: "jumbo", name: "Jumbo", aliases: ["Jumbo"], sellsOnline: true),
        Chain(id: "ah", name: "Albert Heijn", aliases: ["Albert Heijn", "AH"], sellsOnline: true),
        Chain(id: "dirk", name: "Dirk", aliases: ["Dirk"], sellsOnline: true),
        Chain(id: "plus", name: "Plus", aliases: ["PLUS"], sellsOnline: true),
        Chain(id: "aldi", name: "Aldi", aliases: ["ALDI"], sellsOnline: false),
        Chain(id: "lidl", name: "Lidl", aliases: ["Lidl"], sellsOnline: false),
    ]

    /// Catalogue chains in set-up order (Jumbo and Albert Heijn first, as the wireframe shows), or the defaults.
    var knownChains: [Chain] {
        let source = catalogue.chains.isEmpty ? AppModel.defaultChains : catalogue.chains
        let order = AppModel.defaultChains.map(\.id)
        return source.sorted { (order.firstIndex(of: $0.id) ?? 99) < (order.firstIndex(of: $1.id) ?? 99) }
    }

    func chainName(_ id: String) -> String {
        knownChains.first { $0.id == id }?.name ?? id.capitalized
    }
}

/// The large-title header of a root screen (kit NavBar, large variant): the
/// title in display type with an optional small action on the right.
struct LargeTitleHeader<Trailing: View>: View {
    var title: LocalizedStringKey
    /// Stacks the action under the title; used in the narrow iPad sidebar,
    /// where a title beside its action would break mid-word.
    var stacked = false
    @ViewBuilder var trailing: Trailing

    var body: some View {
        Group {
            if stacked {
                VStack(alignment: .leading, spacing: 8) {
                    titleText
                    trailing
                }
            } else {
                HStack(alignment: .center, spacing: 12) {
                    titleText
                    Spacer(minLength: 0)
                    trailing
                }
            }
        }
        .padding(.top, 8)
        .padding(.bottom, 4)
    }

    private var titleText: some View {
        Text(title)
            .loontText(.largeTitle)
            .foregroundStyle(LoontColor.textStrong)
            .accessibilityAddTraits(.isHeader)
    }
}

extension LargeTitleHeader where Trailing == EmptyView {
    init(title: LocalizedStringKey) {
        self.init(title: title, trailing: { EmptyView() })
    }
}
