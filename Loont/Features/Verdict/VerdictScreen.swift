// The verdict (wireframes 5 and 6): one verdict, the saving against your usual
// store, the reason, then the three strategies. Price age always visible.
// The honest no is said as plainly as the yes.
import LoontDecision
import SwiftUI

struct VerdictScreen: View {
    let listID: UUID
    @Environment(AppModel.self) private var app
    @Environment(ListStore.self) private var listStore
    @Environment(CatalogueManager.self) private var catalogue
    @Environment(StoreDirectory.self) private var stores
    @Environment(VerdictSession.self) private var session
    @State private var recorded = false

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
        ScreenScaffold {
            if let result {
                if result.noVerdict {
                    noVerdictBody(result)
                } else if result.isWorthIt {
                    worthItBody(result)
                } else {
                    notWorthItBody(result)
                }
            } else {
                NoticeCard(tone: .info, title: "No prices yet", message: Text("Your list works. For a verdict Loont needs to fetch prices once: connect to the internet."), actionLabel: catalogue.isFetching ? "Fetching…" : "Fetch now") {
                    Task {
                        await catalogue.fetchNow()
                        _ = session.result(for: list, app: app, rebuild: true)
                    }
                }
                .accessibilityIdentifier("no-prices-notice")
            }
        } footer: {
            if let result {
                if result.isWorthIt {
                    PrimaryFooter(note: "Next: buy in the store or online. Counts in Insights.") {
                        LoontButton(title: "Follow this verdict", icon: "checkmark.circle", block: true) { follow(result, list: list) }
                            .accessibilityIdentifier("follow-verdict")
                    }
                } else {
                    PrimaryFooter(note: "Does not count as a saving in Insights") {
                        LoontButton(title: LocalizedStringKey("Buy at \(result.usual.name)"), trailingIcon: "chevron.right", variant: .secondary, block: true) { follow(result, list: list) }
                            .accessibilityIdentifier("buy-at-usual")
                    }
                }
            }
        }
        .navigationTitle("Verdict")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                if let date = catalogue.priceDate {
                    PriceAgeView(label: "prices", date: date, compact: true)
                }
            }
        }
        .onAppear { record(result, list: list) }
        .onChange(of: stores.lastRefresh) { _, _ in
            _ = session.result(for: list, app: app, rebuild: true)
        }
    }

    // MARK: Worth it

    @ViewBuilder
    private func worthItBody(_ result: VerdictResult) -> some View {
        let chains = result.recommendedChains
        let first = result.recommendedRow
        VerdictCard(worthIt: true, instruction: Text(instruction(result)), detail: Text(detail(result)))
        ChartCard {
            ThresholdMeter(savingCents: result.decision.savingCents, thresholdCents: result.thresholdCents, storeName: chains.map(\.name).joined(separator: " + "))
        }
        if let why = result.whyLine {
            MutedText(text: Text("Why: ").bold().foregroundColor(LoontColor.textStrong) + Text(why))
        }
        strategies(result)
        notices(result)
        HStack(spacing: 8) {
            NavigationLink(value: GroceriesRoute.compare(result.list.id)) {
                HStack(spacing: 6) { Text("Compare per store"); Image(systemName: "chevron.right").font(.system(size: 13, weight: .bold)) }
            }
            .buttonStyle(LoontButtonStyle(variant: .secondary, size: .sm))
            .accessibilityIdentifier("compare-per-store")
            LoontButton(title: "Settings", variant: .plain, size: .sm) { app.selectedTab = .settings }
        }
        let _ = first
    }

    private func instruction(_ result: VerdictResult) -> AttributedString {
        let names = result.recommendedChains.map(\.name)
        var text = AttributedString(String(localized: "Go to "))
        var bold = AttributedString(names.joined(separator: String(localized: " and ")))
        bold.inlinePresentationIntent = .stronglyEmphasized
        text += bold
        if names.count == 1, let street = result.recommendedRow?.store?.address.split(separator: ",").first {
            text += AttributedString(" (\(street))")
        }
        text += AttributedString(".")
        return text
    }

    private func detail(_ result: VerdictResult) -> AttributedString {
        var text = AttributedString(String(localized: "You save "))
        var bold = AttributedString(EuroFormat.string(cents: result.decision.savingCents))
        bold.inlinePresentationIntent = .stronglyEmphasized
        text += bold
        text += AttributedString(String(localized: " compared with \(result.usual.name), your usual store."))
        if result.recommendedChains.count == 1, let distance = result.recommendedRow?.distanceMeters {
            text += AttributedString(" " + String(localized: "\(EuroFormat.kilometres(meters: distance)) from you."))
        } else if let extra = result.decision.recommended?.extraDistanceMeters, result.recommendedChains.count > 1 {
            text += AttributedString(" " + String(localized: "\(EuroFormat.kilometres(meters: extra)) further than \(result.usual.name) alone."))
        }
        return text
    }

    // MARK: Not worth it

    @ViewBuilder
    private func notWorthItBody(_ result: VerdictResult) -> some View {
        var stay = AttributedString(String(localized: "Stay with "))
        var bold = AttributedString(result.usual.name)
        let _ = bold.inlinePresentationIntent = .stronglyEmphasized
        let _ = stay += bold
        let _ = stay += AttributedString(".")
        VerdictCard(worthIt: false, instruction: Text(stay), detail: Text(notWorthDetail(result)))
        if let best = result.decision.bestAlternative {
            ChartCard {
                ThresholdMeter(savingCents: best.savingCents, thresholdCents: result.thresholdCents, storeName: result.names(best.chains))
            }
        }
        MutedText(text: Text("No saving worth a trip today. Change your threshold in Settings."))
        strategies(result)
        notices(result)
        HStack(spacing: 8) {
            NavigationLink(value: GroceriesRoute.compare(result.list.id)) {
                HStack(spacing: 6) { Text("Compare per store"); Image(systemName: "chevron.right").font(.system(size: 13, weight: .bold)) }
            }
            .buttonStyle(LoontButtonStyle(variant: .secondary, size: .sm))
            .accessibilityIdentifier("compare-per-store")
            LoontButton(title: "Settings", variant: .plain, size: .sm) { app.selectedTab = .settings }
        }
    }

    private func notWorthDetail(_ result: VerdictResult) -> String {
        guard let best = result.decision.bestAlternative, best.savingCents > 0 else {
            return String(localized: "No other store is cheaper for this list today.")
        }
        let names = result.names(best.chains)
        let label = best.chains.count > 1 ? String(localized: "The best split (\(names))") : String(localized: "The cheapest other store (\(names))")
        var text = String(localized: "\(label) is \(EuroFormat.string(cents: best.savingCents)) less, under your \(EuroFormat.short(cents: result.thresholdCents)) threshold")
        if let extra = best.extraDistanceMeters, extra > 0 {
            text += String(localized: ", and \(EuroFormat.kilometres(meters: extra)) further.")
        } else {
            text += "."
        }
        return text
    }

    // MARK: No verdict

    @ViewBuilder
    private func noVerdictBody(_ result: VerdictResult) -> some View {
        let reasons = result.decision.reasons
        if reasons.contains(.emptyList) {
            NoticeCard(tone: .info, title: "An empty list", message: Text("Add a few products first, then ask again."))
        } else if reasons.contains(.usualChainUnavailable) {
            let status = result.usualRow?.status
            NoticeCard(tone: status == .stale ? .stale : .danger, title: status == .stale ? "Prices out of date" : "No prices for your usual store", message: Text(status == .stale
                ? "\(result.usual.name), your usual store, is from \(result.usual.fetchedAt.map { EuroFormat.age($0) } ?? "an older day") and is left out. No verdict, rather than a guess."
                : "Loont has no prices for \(result.usual.name), your usual store, so there is nothing to compare against. Pick another usual store in Settings."))
        } else {
            NoticeCard(tone: .info, title: "Too few to compare", message: Text("Only \(result.decision.comparableItemCount) of \(result.decision.itemCount) items are comparable. No verdict, rather than a guess. See which items are missing."), actionLabel: nil, action: nil)
                .accessibilityIdentifier("too-few-notice")
            NavigationLink(value: GroceriesRoute.perItem(result.list.id)) {
                HStack(spacing: 6) { Text("Per item"); Image(systemName: "chevron.right").font(.system(size: 13, weight: .bold)) }
            }
            .buttonStyle(LoontButtonStyle(variant: .secondary, size: .sm))
            .accessibilityIdentifier("per-item")
        }
        if !result.decision.strategies.isEmpty {
            strategies(result)
        }
        notices(result)
    }

    // MARK: Shared pieces

    @ViewBuilder
    private func strategies(_ result: VerdictResult) -> some View {
        let footer = result.strategiesFooter
        GroupedSection(footer: footer.isEmpty ? nil : Text(footer)) {
            ForEach(Array(result.decision.strategies.enumerated()), id: \.offset) { _, strategy in
                StrategyRowView(
                    label: Text(strategyLabel(strategy, result: result)),
                    tag: strategy.kind == .usual ? "usual" : nil,
                    totalCents: strategy.totalCents,
                    partial: strategy.coveredItemCount < result.decision.itemCount,
                    extra: strategy.kind == .usual ? nil : strategy.extraDistanceMeters.flatMap { $0 > 0 ? "+ \(EuroFormat.kilometres(meters: $0))" : nil },
                    recommended: strategy.recommended
                )
                .accessibilityIdentifier("strategy-\(strategy.kind.rawValue)")
            }
        }
    }

    private func strategyLabel(_ strategy: Strategy, result: VerdictResult) -> String {
        switch strategy.kind {
        case .split: return String(localized: "\(result.names(strategy.chains)), \(strategy.chains.count) stores")
        case .single, .usual: return String(localized: "Everything at \(result.names(strategy.chains))")
        }
    }

    @ViewBuilder
    private func notices(_ result: VerdictResult) -> some View {
        if !result.staleChains.isEmpty {
            let names = result.staleChains.map(\.chain.name).joined(separator: ", ")
            let age = result.staleChains.first?.chain.fetchedAt.map { EuroFormat.age($0) } ?? ""
            NoticeCard(tone: .stale, title: "Prices out of date", message: Text("\(names) is from \(age) and is left out. Verdict based on \(result.participatingCount) stores."))
                .accessibilityIdentifier("stale-notice")
        }
        if !result.tooFewChains.isEmpty, !result.noVerdict {
            let names = result.tooFewChains.map(\.chain.name).joined(separator: ", ")
            NoticeCard(tone: .info, title: "Left out", message: Text("\(names): too few of your items are comparable there, so it was not compared."))
        }
    }

    // MARK: Actions

    private func record(_ result: VerdictResult?, list: GroceryList) {
        guard let result, !recorded else { return }
        recorded = true
        listStore.recordVerdict(for: list, kind: result.decision.verdict.rawValue, storeName: result.isWorthIt ? result.recommendedChains.map(\.name).joined(separator: " + ") : result.usual.name)
    }

    private func follow(_ result: VerdictResult, list: GroceryList) {
        let verdict = VerdictBuilder.makeFollowed(result)
        listStore.follow(verdict)
        session.followed[list.id] = verdict
        app.push(.buy(listID: list.id))
    }
}
