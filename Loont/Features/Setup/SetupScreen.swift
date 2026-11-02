// Set-up, once (wireframe 1): two questions, then you are in. Both can change
// later in Settings. No account, no e-mail.
import SwiftUI

struct SetupScreen: View {
    @Environment(AppModel.self) private var app
    @Environment(Settings.self) private var settings
    @State private var usual = "jumbo"
    @State private var leaveFrom: LeaveFrom = .current
    @State private var homeAddress = ""
    @State private var showMore = false
    @FocusState private var addressFocused: Bool

    private var chains: [Chain] {
        let all = app.knownChains
        return showMore ? all : Array(all.prefix(2))
    }
    private var moreNames: String { app.knownChains.dropFirst(2).map(\.name).joined(separator: " · ") }

    var body: some View {
        ScreenScaffold {
            VStack(alignment: .leading, spacing: 12) {
                Wordmark(size: 44)
                Text("Welcome to Loont")
                    .loontText(.largeTitle)
                    .foregroundStyle(LoontColor.textStrong)
                    .accessibilityIdentifier("setup-title")
                Text("Loont tells you whether another supermarket, or an extra trip, is worth it.")
                    .loontText(.body)
                    .foregroundStyle(LoontColor.textMuted)
            }
            .padding(.top, 16)

            GroupedSection(header: "Where do you usually shop?") {
                ForEach(chains) { chain in
                    ChoiceRow(label: Text(chain.name), selected: usual == chain.id) { usual = chain.id }
                        .accessibilityIdentifier("setup-chain-\(chain.id)")
                }
                if !showMore {
                    ListRow(title: Text(moreNames), subtitle: Text("Show more stores")) {
                        withAnimation(LoontMotion.standard) { showMore = true }
                    }
                    .accessibilityIdentifier("setup-more-stores")
                }
            }

            GroupedSection(header: "Where do you leave from?", footer: Text("Your location stays on your \(Device.word); it is only used to find stores near you.")) {
                ChoiceRow(label: Text("Use my current location"), detail: Text("Auto-detected"), icon: "location", selected: leaveFrom == .current) { leaveFrom = .current }
                    .accessibilityIdentifier("setup-leave-current")
                ChoiceRow(label: Text("Home"), detail: Text(homeAddress.isEmpty ? String(localized: "Add your address") : homeAddress), icon: "house", selected: leaveFrom == .home) {
                    leaveFrom = .home
                    addressFocused = true
                }
                .accessibilityIdentifier("setup-leave-home")
                if leaveFrom == .home {
                    TextField("Street and town, e.g. Keizersgracht 1, Amsterdam", text: $homeAddress)
                        .loontText(.body)
                        .textContentType(.fullStreetAddress)
                        .focused($addressFocused)
                        .padding(.horizontal, LoontSpace.rowPaddingX)
                        .frame(minHeight: LoontSpace.rowMinHeight)
                        .accessibilityIdentifier("setup-home-address")
                }
            }
        } footer: {
            PrimaryFooter(note: "No account needed. Lists stay on your \(Device.word) and in your own iCloud.") {
                LoontButton(title: "Done", block: true) { finish() }
                    .accessibilityIdentifier("setup-done")
            }
        }
        .onAppear {
            usual = settings.usualChainID
            leaveFrom = settings.leaveFrom
            homeAddress = settings.homeAddress
        }
    }

    private func finish() {
        settings.usualChainID = usual
        settings.leaveFrom = leaveFrom
        let trimmed = homeAddress.trimmingCharacters(in: .whitespacesAndNewlines)
        if trimmed != settings.homeAddress {
            settings.homeAddress = trimmed
            settings.homeCoordinate = nil
        }
        settings.setupComplete = true
    }
}
