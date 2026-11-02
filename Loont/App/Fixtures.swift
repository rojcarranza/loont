// Sample lists and history for UI tests and screenshots: the lists the
// wireframes show, with the shopper's usual store Jumbo and home at
// Keizersgracht 1.
import CoreLocation
import Foundation

enum Fixtures {
    static let weeklyGroups: [(String, Int)] = [
        ("milk-semi-1l", 2000), ("bananas-kg", 1000), ("peanut-butter-350g", 1000), ("eggs-10", 1000), ("chicken-breast-kg", 1000), ("wholemeal-bread", 2000),
        ("butter-250g", 1000), ("gouda-young-500g", 1000), ("yoghurt-1l", 1000), ("apples-kg", 1000), ("potatoes-2kg", 1000), ("onions-1kg", 1000),
        ("tomatoes-500g", 1000), ("cucumber", 1000), ("orange-juice-1l", 1000), ("minced-beef-500g", 1000), ("passata-700g", 2000), ("ham-150g", 1000),
    ]
    static let monthlyGroups: [(String, Int)] = [
        ("rice-1kg", 2000), ("pasta-500g", 3000), ("olive-oil-750ml", 1000), ("sunflower-oil-1l", 1000), ("coffee-500g", 1000), ("tea-40", 1000),
        ("flour-1kg", 1000), ("sugar-1kg", 1000), ("toilet-paper-12", 1000),
    ]
    static let lastWeekGroups: [(String, Int)] = Array(weeklyGroups.dropLast(1))
    /// A party list: mostly specialty items the usual store does not carry, so too few are comparable.
    static let tooFewGroups: [(String, Int)] = [
        ("oat-drink-barista-1l", 2000), ("kombucha-330ml", 4000), ("tortilla-chips-200g", 2000), ("guacamole-150g", 1000), ("halloumi-225g", 1000), ("mochi-6", 1000),
        ("prosecco-750ml", 2000), ("crisps-200g", 2000), ("cola-1.5l", 2000), ("chocolate-180g", 1000), ("pizza-margherita", 2000), ("lemons-3", 1000),
    ]

    static func install(into app: AppModel) {
        let settings = app.settings
        settings.usualChainID = "jumbo"
        settings.thresholdCents = 300
        settings.maxStores = 2
        settings.leaveFrom = .current
        settings.homeAddress = "Keizersgracht 1, Amsterdam"
        settings.homeCoordinate = FixtureStoreFinder.origin
        settings.setupComplete = true

        let store = app.listStore
        store.deleteEverything()
        guard app.options.scenario != .empty else { return }
        guard let db = app.catalogue.database else {
            // No catalogue (noPrices scenario): the list still exists, with names from the seed file.
            if let seedURL = Bundle.main.url(forResource: "seed", withExtension: "json"), let seed = try? SeedCatalogue.load(from: seedURL) {
                let list = store.createList(name: "Weekly groceries")
                for (groupID, quantity) in weeklyGroups {
                    if let g = seed.groups.first(where: { $0.id == groupID }) {
                        let group = ProductGroup(id: g.id, name: g.name, hint: g.hint, unit: g.unit, stepMilli: g.stepMilli, defaultMilli: g.defaultMilli, category: g.category, brand: g.brand, searchText: "", sort: 0)
                        store.addItem(to: list, group: group, brandName: g.brand, quantityMilli: quantity)
                    }
                }
            }
            return
        }
        let calendar = Calendar.current
        let now = Date.now

        func make(_ name: String, _ groups: [(String, Int)], daysAgo: Int, lockPeanutButter: Bool = false) -> GroceryList {
            let created = calendar.date(byAdding: .day, value: -daysAgo, to: now) ?? now
            let list = store.createList(name: name, createdAt: created)
            for (groupID, quantity) in groups {
                guard let group = try? db.group(id: groupID) else { continue }
                let item = store.addItem(to: list, group: group, brandName: group.brand, quantityMilli: quantity)
                if lockPeanutButter, groupID == "peanut-butter-350g" { item.brandLocked = true }
            }
            list.updatedAt = created
            return list
        }

        if app.options.scenario == .tooFew {
            _ = make("Party", tooFewGroups, daysAgo: 0)
        }
        let weekly = make("Weekly groceries", weeklyGroups, daysAgo: 0, lockPeanutButter: true)
        let monthly = make("Monthly stock-up", monthlyGroups, daysAgo: 2)
        let lastWeek = make("Last week", lastWeekGroups, daysAgo: 7)
        store.recordVerdict(for: monthly, kind: "stay", storeName: "Jumbo", at: calendar.date(byAdding: .day, value: -2, to: now) ?? now)
        store.recordVerdict(for: lastWeek, kind: "go", storeName: "Dirk", at: calendar.date(byAdding: .day, value: -7, to: now) ?? now)

        if app.options.seedDemoHistory {
            // Four followed and bought verdicts over the last four weeks (wireframe: € 23.40 this month is sample data; here the dates are relative).
            let history: [(Int, String, String, Int, Int, Int, String?, Int?)] = [
                // days ago, kind, store, saving, total recommended, total usual, cheapest store, cheapest saving
                (28, "go", "Dirk", 680, 5210, 5890, "Dirk", 680),
                (21, "go", "Dirk", 530, 5480, 6010, "Dirk", 530),
                (14, "stay", "Jumbo", 0, 5620, 5620, "Jumbo", nil),
                (7, "go", "Dirk", 410, 5420, 5830, "Dirk", 410),
            ]
            for (days, kind, storeName, saving, total, usual, cheapest, cheapestSaving) in history {
                let date = calendar.date(byAdding: .day, value: -days, to: now) ?? now
                let verdict = FollowedVerdict(listID: weekly.id, listName: "Weekly groceries", decidedAt: date)
                verdict.verdictKind = kind
                verdict.recommendedChainIDs = [storeName.lowercased()]
                verdict.recommendedStoreName = storeName
                verdict.usualChainID = "jumbo"
                verdict.usualStoreName = "Jumbo"
                verdict.totalRecommendedCents = total
                verdict.totalUsualCents = usual
                verdict.savingCents = saving
                verdict.itemCount = 18
                verdict.comparableCount = 17
                verdict.cheapestChainID = cheapest?.lowercased()
                verdict.cheapestStoreName = cheapest
                verdict.cheapestSavingCents = cheapestSaving
                store.follow(verdict)
                store.markBought(verdict, chainID: storeName.lowercased(), at: date)
            }
        }
        store.save()
    }
}
