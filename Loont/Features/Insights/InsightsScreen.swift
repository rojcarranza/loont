// Insights, the home (wireframe 2): the saving, what the price data says
// about your own lists, the latest verdict, all followed verdicts, price age.
import SwiftUI

struct InsightsTab: View {
    @State private var path: [InsightsRoute] = []

    var body: some View {
        NavigationStack(path: $path) {
            InsightsScreen(path: $path)
                .navigationDestination(for: InsightsRoute.self) { route in
                    switch route {
                    case .followed: FollowedVerdictsScreen()
                    }
                }
        }
    }
}

enum InsightsRoute: Hashable { case followed }

struct InsightsScreen: View {
    @Binding var path: [InsightsRoute]
    @Environment(AppModel.self) private var app
    @Environment(CatalogueManager.self) private var catalogue
    @Environment(ListStore.self) private var listStore

    var body: some View {
        let snapshot = InsightsModel.build(app: app)
        ScreenScaffold {
            LargeTitleHeader(title: "Insights")
            SavingsHero(cents: snapshot.savedThisMonthCents, caption: Text(heroCaption(snapshot)))

            if !snapshot.bars.isEmpty {
                ChartCard(title: "Saved per verdict this month", caption: Text("Counts only verdicts you marked Done on the Buy screen.")) {
                    SavingsBars(data: snapshot.bars)
                }
            }

            if snapshot.weeks.count >= 2, let name = snapshot.weeklyListName {
                ChartCard(title: LocalizedStringKey("Cheapest for your \(name.lowercased())"), caption: Text("Green: another store beat \(snapshot.usualName), your usual store, that week.")) {
                    WeekStrip(weeks: snapshot.weeks, usualName: snapshot.usualName)
                }
            }

            GroupedSection(header: "What your lists say") {
                if snapshot.lines.isEmpty {
                    InsightRow(icon: "basket", text: Text(catalogue.hasPrices ? "Add a list in Groceries and ask “Is it worth it?” to see what the prices say about it." : "Loont needs prices before it can say anything about your lists."))
                } else {
                    ForEach(snapshot.lines) { line in
                        InsightRow(icon: line.icon, text: Text(line.text))
                    }
                }
            }

            GroupedSection {
                if let latest = snapshot.latest {
                    ListRow(title: Text("Latest verdict · \(latest.name)"), subtitle: Text(latest.lastVerdictAt.map { EuroFormat.day($0) } ?? ""), action: { app.openVerdict(listID: latest.id) }) {
                        verdictPill(latest)
                    }
                    .accessibilityIdentifier("latest-verdict")
                } else {
                    ListRow(title: Text("No verdict yet"), subtitle: Text("Build a list in Groceries and ask “Is it worth it?”."), chevron: false)
                }
                ListRow(title: Text("All followed verdicts"), subtitle: Text(allTimeCaption(snapshot)), chevron: true, action: { path.append(.followed) })
                    .accessibilityIdentifier("all-followed")
            }

            if catalogue.hasPrices {
                priceAgeLine
            } else {
                NoticeCard(tone: .info, title: "No prices yet", message: Text("Your list works. For a verdict Loont needs to fetch prices once: connect to the internet."), actionLabel: catalogue.isFetching ? "Fetching…" : "Fetch now") {
                    Task { await catalogue.fetchNow() }
                }
                .accessibilityIdentifier("no-prices-notice")
            }
        }
        .navigationTitle("Insights")
        .toolbar(.hidden, for: .navigationBar)
    }

    private func heroCaption(_ snapshot: InsightsSnapshot) -> String {
        if snapshot.followedThisMonth == 0 {
            return String(localized: "No verdicts followed yet · compared with \(snapshot.usualName), your usual store")
        }
        if snapshot.followedThisMonth == 1 {
            return String(localized: "1 verdict followed · compared with \(snapshot.usualName), your usual store")
        }
        return String(localized: "\(snapshot.followedThisMonth) verdicts followed · compared with \(snapshot.usualName), your usual store")
    }

    private func allTimeCaption(_ snapshot: InsightsSnapshot) -> String {
        guard let since = snapshot.sinceMonth else { return String(localized: "none yet") }
        return String(localized: "since \(since) \(EuroFormat.string(cents: snapshot.savedAllTimeCents))")
    }

    @ViewBuilder
    private func verdictPill(_ list: GroceryList) -> some View {
        switch list.lastVerdictKind {
        case "go": Pill(LocalizedStringKey("Worth it: \(list.lastVerdictStoreName ?? "")"), tone: .yes, small: true)
        case "stay": Pill("Not worth it", tone: .no, small: true)
        default: Pill("No verdict", tone: .neutral, small: true)
        }
    }

    private var priceAgeLine: some View {
        HStack(spacing: 8) {
            if let date = catalogue.priceDate {
                PriceAgeView(label: "Prices from", date: date)
            }
            let noData = catalogue.noDataChains.map(\.name)
            let stale = catalogue.staleChains.map(\.name)
            if !noData.isEmpty {
                Text("· \(noData.joined(separator: ", ")): no prices").loontText(.footnote).foregroundStyle(LoontColor.textMuted)
            }
            if !stale.isEmpty {
                Text("· \(stale.joined(separator: ", ")): out of date").loontText(.footnote).foregroundStyle(LoontColor.statusStaleFg)
            }
        }
        .padding(.horizontal, 4)
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("price-age")
    }
}

/// Every verdict the shopper followed, newest first, with what it counted.
struct FollowedVerdictsScreen: View {
    @Environment(ListStore.self) private var listStore

    var body: some View {
        let verdicts = listStore.followedVerdicts()
        ScreenScaffold {
            if verdicts.isEmpty {
                NoticeCard(tone: .info, title: "No followed verdicts yet", message: Text("Follow a verdict and tap Done on the Buy screen; its saving counts here."))
            } else {
                GroupedSection(footer: Text("A saving counts once you tap “Done, I bought at…” on the Buy screen.")) {
                    ForEach(verdicts) { verdict in
                        ListRow(title: Text(verdict.listName), subtitle: Text(subtitle(verdict)), value: Text(verdict.isBought ? EuroFormat.string(cents: verdict.countedSavingCents) : "—"), chevron: false)
                    }
                }
            }
        }
        .navigationTitle("Followed verdicts")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func subtitle(_ verdict: FollowedVerdict) -> String {
        let day = EuroFormat.day(verdict.decidedAt)
        switch verdict.verdictKind {
        case "go": return String(localized: "\(day) · Worth it: \(verdict.recommendedStoreName)") + (verdict.isBought ? "" : String(localized: " · not bought yet"))
        case "stay": return String(localized: "\(day) · Not worth it, stayed with \(verdict.usualStoreName)")
        default: return String(localized: "\(day) · No verdict")
        }
    }
}
