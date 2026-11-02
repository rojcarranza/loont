// Settings (wireframe 10): every number the verdict uses is the shopper's
// own; nothing is fetched from outside. Defaults: threshold € 3, at most 2 stores.
import SwiftUI

enum SettingsRoute: Hashable { case usualStore, leaveFrom, homeAddress, storesNearYou, language, about }

struct SettingsTab: View {
    @State private var path: [SettingsRoute] = []

    var body: some View {
        NavigationStack(path: $path) {
            SettingsScreen(path: $path)
                .navigationDestination(for: SettingsRoute.self) { route in
                    switch route {
                    case .usualStore: UsualStoreScreen()
                    case .leaveFrom: LeaveFromScreen()
                    case .homeAddress: HomeAddressScreen()
                    case .storesNearYou: StoresNearYouScreen()
                    case .language: LanguageScreen()
                    case .about: AboutScreen()
                    }
                }
        }
    }
}

struct SettingsScreen: View {
    @Binding var path: [SettingsRoute]
    @Environment(AppModel.self) private var app
    @Environment(Settings.self) private var settings
    @Environment(StoreDirectory.self) private var stores

    var body: some View {
        @Bindable var settings = settings
        ScreenScaffold {
            LargeTitleHeader(title: "Settings")
            GroupedSection(header: "Stores") {
                link(.usualStore, icon: "storefront", title: "Usual store", value: app.usualStoreName, id: "settings-usual-store")
                link(.leaveFrom, icon: "location", title: "Where you leave from", value: settings.leaveFrom == .current ? String(localized: "Current location") : String(localized: "Home"), id: "settings-leave-from")
                link(.homeAddress, icon: "house", title: "Home address", value: settings.homeAddress.isEmpty ? String(localized: "Not set") : settings.homeAddress, id: "settings-home")
                link(.storesNearYou, icon: "mappin.and.ellipse", title: "Stores near you", value: stores.foundCount == 0 ? String(localized: "none yet") : String(localized: "\(stores.foundCount) found"), id: "settings-stores")
            }

            GroupedSection(header: "When a trip is worth it", footer: Text("A different store only wins when it saves at least this much.")) {
                ListRow(icon: "eurosign", tone: .saving, title: Text("Worth it from"), chevron: false) {
                    QuantityStepper(valueMilli: $settings.thresholdCents, minMilli: Settings.thresholdRange.lowerBound, maxMilli: Settings.thresholdRange.upperBound, stepMilli: Settings.thresholdStepCents, format: { EuroFormat.short(cents: $0) }, accessibilityIdentifier: "threshold")
                }
                ListRow(icon: "arrow.triangle.branch", tone: .saving, title: Text("Max stores per trip"), chevron: false) {
                    QuantityStepper(valueMilli: Binding(get: { settings.maxStores * 1000 }, set: { settings.maxStores = $0 / 1000 }), unit: "", minMilli: Settings.maxStoresRange.lowerBound * 1000, maxMilli: Settings.maxStoresRange.upperBound * 1000, stepMilli: 1000, format: { "\($0 / 1000)" }, accessibilityIdentifier: "max-stores")
                }
            }

            GroupedSection(header: "App") {
                link(.language, icon: "globe", tone: .neutral, title: "Language", value: String(localized: "English · Dutch coming"), id: "settings-language")
                ListRow(icon: "creditcard", tone: .neutral, title: Text("Loyalty cards (later)"), value: Text("—"), chevron: false, disabled: true)
                link(.about, icon: "info.circle", tone: .neutral, title: "About prices and sources", value: nil, id: "settings-about")
                ListRow(icon: "arrow.counterclockwise", tone: .neutral, title: Text("Show set-up again"), chevron: true, action: { settings.setupComplete = false })
                    .accessibilityIdentifier("settings-setup-again")
            }
        }
        .navigationTitle("Settings")
        .toolbar(.hidden, for: .navigationBar)
    }

    private func link(_ route: SettingsRoute, icon: String, tone: TileTone = .brand, title: LocalizedStringKey, value: String?, id: String) -> some View {
        ListRow(icon: icon, tone: tone, title: Text(title), value: value.map { Text($0) }, chevron: true, action: { path.append(route) })
            .accessibilityIdentifier(id)
    }
}

struct UsualStoreScreen: View {
    @Environment(AppModel.self) private var app
    @Environment(Settings.self) private var settings

    var body: some View {
        ScreenScaffold {
            GroupedSection(header: "Where do you usually shop?", footer: Text("Every saving is measured against this store.")) {
                ForEach(app.knownChains) { chain in
                    ChoiceRow(label: Text(chain.name), selected: settings.usualChainID == chain.id) { settings.usualChainID = chain.id }
                        .accessibilityIdentifier("usual-\(chain.id)")
                }
            }
        }
        .navigationTitle("Usual store")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct LeaveFromScreen: View {
    @Environment(AppModel.self) private var app
    @Environment(Settings.self) private var settings

    var body: some View {
        ScreenScaffold {
            GroupedSection(header: "Where do you leave from?", footer: Text("Your location stays on your \(Device.word); it is only used to find stores near you.")) {
                ChoiceRow(label: Text("Use my current location"), detail: Text("Auto-detected"), icon: "location", selected: settings.leaveFrom == .current) { settings.leaveFrom = .current; Task { await app.refreshStores(force: true) } }
                ChoiceRow(label: Text("Home"), detail: Text(settings.homeAddress.isEmpty ? String(localized: "Add your address") : settings.homeAddress), icon: "house", selected: settings.leaveFrom == .home) { settings.leaveFrom = .home; Task { await app.refreshStores(force: true) } }
            }
        }
        .navigationTitle("Where you leave from")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct HomeAddressScreen: View {
    @Environment(AppModel.self) private var app
    @Environment(Settings.self) private var settings
    @Environment(\.dismiss) private var dismiss
    @State private var address = ""
    @FocusState private var focused: Bool

    var body: some View {
        ScreenScaffold {
            GroupedSection(header: "Home address", footer: Text("Street and town are enough. Loont looks the address up once and keeps only the point on the map, on your \(Device.word).")) {
                TextField("e.g. Keizersgracht 1, Amsterdam", text: $address)
                    .loontText(.body)
                    .textContentType(.fullStreetAddress)
                    .focused($focused)
                    .submitLabel(.done)
                    .onSubmit { save() }
                    .padding(.horizontal, LoontSpace.rowPaddingX)
                    .frame(minHeight: LoontSpace.rowMinHeight)
                    .accessibilityIdentifier("home-address-field")
            }
        } footer: {
            PrimaryFooter {
                LoontButton(title: "Save", block: true) { save() }
                    .accessibilityIdentifier("home-address-save")
            }
        }
        .navigationTitle("Home address")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { address = settings.homeAddress; focused = true }
    }

    private func save() {
        let trimmed = address.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed != settings.homeAddress {
            settings.homeAddress = trimmed
            settings.homeCoordinate = nil
        }
        Task { await app.refreshStores(force: true) }
        dismiss()
    }
}

struct StoresNearYouScreen: View {
    @Environment(AppModel.self) private var app
    @Environment(Settings.self) private var settings
    @Environment(StoreDirectory.self) private var stores
    @Environment(CatalogueManager.self) private var catalogue

    var body: some View {
        ScreenScaffold {
            if let label = stores.originLabel {
                MutedText(text: Text("Distances from \(label), as the crow flies."))
            }
            if let error = stores.lastError {
                NoticeCard(tone: .offline, title: "Could not look up every store", message: Text(error), actionLabel: stores.isRefreshing ? "Looking…" : "Try again") {
                    Task { await app.refreshStores(force: true) }
                }
            }
            ForEach(app.knownChains) { chain in
                let found = stores.stores(for: chain.id)
                GroupedSection(header: LocalizedStringKey(chain.name)) {
                    if found.isEmpty {
                        ListRow(title: Text(stores.isRefreshing ? "Looking…" : "No store found nearby"), subtitle: Text(stores.failedChains.contains(chain.id) ? "The map search did not answer; try again later." : "Within about 12 km of where you leave."), chevron: false)
                    }
                    ForEach(found) { store in
                        let chosen = stores.chosenStore(for: chain.id, manual: settings.manualStores)?.id == store.id
                        ChoiceRow(label: Text(store.address.isEmpty ? store.name : store.address), detail: Text(stores.origin.map { EuroFormat.kilometres(meters: store.distanceMeters(from: $0)) } ?? ""), selected: chosen) {
                            if found.first?.id == store.id { settings.manualStores[chain.id] = nil } else { settings.manualStores[chain.id] = store.id }
                        }
                    }
                }
            }
            LoontButton(title: stores.isRefreshing ? "Looking…" : "Look again", icon: "arrow.clockwise", variant: .secondary, size: .md) {
                Task { await app.refreshStores(force: true) }
            }
            .disabled(stores.isRefreshing)
        }
        .navigationTitle("Stores near you")
        .navigationBarTitleDisplayMode(.inline)
        .task { await app.refreshStores() }
    }
}

struct LanguageScreen: View {
    var body: some View {
        ScreenScaffold {
            GroupedSection(header: "Language", footer: Text("Dutch is coming as a translation. Product names stay as the chains sell them, in Dutch, with an English hint where it helps.")) {
                ChoiceRow(label: Text("English"), selected: true) {}
                ListRow(title: Text("Nederlands"), subtitle: Text("Coming"), chevron: false, disabled: true)
            }
        }
        .navigationTitle("Language")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct AboutScreen: View {
    @Environment(CatalogueManager.self) private var catalogue

    var body: some View {
        ScreenScaffold {
            MutedText(text: Text("Loont compares the whole list per store, after promotions, with prices from a catalogue it refreshes every day. Every price shows its age; a chain older than 48 hours is stale and left out, never shown as current."))
            GroupedSection(header: "Prices on this \(Device.word)") {
                if case .ready(let info) = catalogue.state {
                    ListRow(title: Text("Catalogue"), value: Text(info.version), chevron: false)
                    ListRow(title: Text("Generated"), value: Text("\(EuroFormat.day(info.generatedAt)) \(EuroFormat.clock(info.generatedAt))"), chevron: false)
                    ForEach(catalogue.chains) { chain in
                        ListRow(title: Text(chain.name), value: Text(chain.fetchedAt.map { "\(EuroFormat.day($0)) \(EuroFormat.clock($0))" } ?? String(localized: "no prices")), chevron: false)
                    }
                } else {
                    ListRow(title: Text("No prices yet"), subtitle: Text("Fetch once to install the catalogue."), chevron: false)
                }
            }
            if let error = catalogue.lastError {
                NoticeCard(tone: .offline, title: "Could not fetch prices", message: Text(error))
                    .accessibilityIdentifier("fetch-error")
            }
            if case .ready(let info) = catalogue.state, !info.source.isEmpty {
                NoticeCard(tone: .info, title: "Development sample", message: Text(info.source))
            }
            LoontButton(title: catalogue.isFetching ? "Fetching…" : "Fetch now", icon: "arrow.down.circle", variant: .secondary, size: .md) {
                Task { await catalogue.fetchNow() }
            }
            .disabled(catalogue.isFetching)
            .accessibilityIdentifier("fetch-now")
            MutedText(text: Text("Sources: the chains' published prices, collected by Loont's own daily pipeline. Loont never takes a payment, stores a card or shares your lists."), style: .footnote)
        }
        .navigationTitle("About prices and sources")
        .navigationBarTitleDisplayMode(.inline)
    }
}
