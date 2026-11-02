// Unit tests for the app's own logic: formatting, the catalogue reader, the
// store name rule, staleness, the verdict assembly, insights and the counted
// saving. Each test names its source (PRD or design) and uses the development
// seed, not synthetic rows.
import CoreLocation
import LoontDecision
import SwiftData
import XCTest
@testable import Loont

@MainActor
final class FormattingTests: XCTestCase {
    // Design system README: "€ 4.10" with a no-break space, "1.9 km", "2 ×".
    func testEuroAndDistanceAndQuantity() {
        XCTAssertEqual(EuroFormat.string(cents: 410), "€\u{00A0}4.10")
        XCTAssertEqual(EuroFormat.string(cents: 5), "€\u{00A0}0.05")
        XCTAssertEqual(EuroFormat.short(cents: 300), "€\u{00A0}3")
        XCTAssertEqual(EuroFormat.short(cents: 350), "€\u{00A0}3.50")
        XCTAssertEqual(EuroFormat.kilometres(meters: 1900), "1.9 km")
        XCTAssertEqual(EuroFormat.kilometres(meters: 40), "0.1 km")
        XCTAssertEqual(EuroFormat.quantity(milli: 2000, unit: "×"), "2\u{00A0}×")
        XCTAssertEqual(EuroFormat.quantity(milli: 1500, unit: "kg"), "1.5\u{00A0}kg")
    }

    // PRD §7 matching, "price per 100 g, litre or piece"; design kit data.jsx shows "€ 0.91 / 100 g" for Calvé 350 g at € 3.19.
    func testUnitPriceFromTheFilesSize() {
        XCTAssertEqual(EuroFormat.unitPrice(cents: 319, amount: 350, unit: "gram"), "€\u{00A0}0.91 / 100 g")
        XCTAssertEqual(EuroFormat.unitPrice(cents: 189, amount: 1000, unit: "gram"), "€\u{00A0}1.89 / kg")
        XCTAssertEqual(EuroFormat.unitPrice(cents: 399, amount: 75, unit: "millilitre"), "€\u{00A0}53.20 / L")
        XCTAssertEqual(EuroFormat.unitPrice(cents: 449, amount: 6, unit: "piece"), "€\u{00A0}0.75 / piece")
        XCTAssertNil(EuroFormat.unitPrice(cents: 89, amount: 1, unit: "piece"), "one piece has no unit price of its own")
        XCTAssertNil(EuroFormat.unitPrice(cents: 89, amount: nil, unit: nil), "no size, no unit price")
    }

    // PRD P0-3: every price shows its age.
    func testPriceAgeWords() {
        let calendar = Calendar(identifier: .gregorian)
        let now = calendar.date(from: DateComponents(year: 2026, month: 10, day: 30, hour: 12))!
        XCTAssertEqual(EuroFormat.day(now, now: now, calendar: calendar), "today")
        XCTAssertEqual(EuroFormat.day(now.addingTimeInterval(-86_400), now: now, calendar: calendar), "yesterday")
        XCTAssertEqual(EuroFormat.age(now.addingTimeInterval(-3 * 86_400), now: now, calendar: calendar), "3 days ago")
    }
}

@MainActor
final class CatalogueTests: XCTestCase {
    private var directory: URL!

    override func setUpWithError() throws {
        directory = FileManager.default.temporaryDirectory.appendingPathComponent("LoontTests-\(UUID().uuidString)", isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
    }

    override func tearDownWithError() throws {
        try? FileManager.default.removeItem(at: directory)
    }

    private func seedURL() throws -> URL {
        try XCTUnwrap(Bundle(for: AppModel.self).url(forResource: "seed", withExtension: "json"))
    }

    // TECH-RESEARCH §7: the catalogue is plain SQLite with a normalised search text; Lidl has no prices.
    func testSeedWritesAndReadsBack() throws {
        let seed = try SeedCatalogue.load(from: try seedURL())
        let file = directory.appendingPathComponent("catalogue.sqlite")
        try seed.write(to: file, now: .now)
        let db = try CatalogueDatabase(path: file.path, readOnly: true)
        let chains = try db.chains()
        XCTAssertEqual(chains.map(\.id).sorted(), ["ah", "aldi", "dirk", "jumbo", "lidl", "plus"])
        XCTAssertNil(chains.first { $0.id == "lidl" }?.fetchedAt, "Lidl has no prices in v1")
        XCTAssertNotNil(chains.first { $0.id == "jumbo" }?.fetchedAt)
        let milk = try db.searchGroups("halfvolle melk")
        XCTAssertEqual(milk.first?.id, "milk-semi-1l")
        XCTAssertEqual(try db.searchGroups("Pindakaas").first?.id, "peanut-butter-350g", "accents and case do not matter")
        let offers = try db.products(groupID: "peanut-butter-350g")
        XCTAssertEqual(offers.first { $0.chainID == "aldi" }?.tier, .houseBrandSubstitute)
        XCTAssertNil(offers.first { $0.chainID == "plus" }, "Plus does not carry the branded peanut butter")
        XCTAssertEqual(try db.info()?.schemaVersion, CatalogueDatabase.schemaVersion)
    }

    // PRD P0-3: a chain older than 48 hours is stale; no fetch means no data.
    func testStaleAfter48Hours() {
        let now = Date()
        XCTAssertEqual(CatalogueRules.status(fetchedAt: now.addingTimeInterval(-47 * 3600), now: now), .fresh)
        XCTAssertEqual(CatalogueRules.status(fetchedAt: now.addingTimeInterval(-49 * 3600), now: now), .stale)
        XCTAssertEqual(CatalogueRules.status(fetchedAt: nil, now: now), .noData)
    }

    // Edge state "No prices yet": the manager starts missing and installs the seed on fetch.
    func testManagerInstallsSeedOnFetchNow() async throws {
        let manager = CatalogueManager(directory: directory, seedURL: try seedURL())
        manager.load(installSeedIfMissing: false)
        XCTAssertEqual(manager.state, .missing)
        XCTAssertFalse(manager.hasPrices)
        await manager.fetchNow()
        XCTAssertTrue(manager.hasPrices)
        XCTAssertEqual(manager.noDataChains.map(\.id), ["lidl"])
        XCTAssertEqual(manager.staleChains.count, 0)
        let fetched = try XCTUnwrap(manager.priceDate)
        let components = Calendar.current.dateComponents([.hour, .minute], from: fetched)
        XCTAssertEqual(components.hour, 6)
        XCTAssertEqual(components.minute, 10)
    }
}

@MainActor
final class StoreRuleTests: XCTestCase {
    // TECH-RESEARCH §6: match the map result's name against the chain's aliases; leave "AH to go" out.
    func testStoreNameMatching() {
        let ah = Chain(id: "ah", name: "Albert Heijn", aliases: ["Albert Heijn", "Albert Heijn XL", "AH"], sellsOnline: true)
        XCTAssertTrue(StoreNameMatcher.matches(name: "Albert Heijn", chain: ah))
        XCTAssertTrue(StoreNameMatcher.matches(name: "Albert Heijn XL Osdorp", chain: ah))
        XCTAssertTrue(StoreNameMatcher.matches(name: "AH Van Woustraat", chain: ah))
        XCTAssertFalse(StoreNameMatcher.matches(name: "AH to go Amstel", chain: ah))
        XCTAssertFalse(StoreNameMatcher.matches(name: "Gall & Gall", chain: ah))
        let plus = Chain(id: "plus", name: "Plus", aliases: ["PLUS", "Plus"], sellsOnline: true)
        XCTAssertTrue(StoreNameMatcher.matches(name: "PLUS Koornstra", chain: plus))
        XCTAssertTrue(StoreNameMatcher.matches(name: "Nirva Pharma Plus", chain: plus), "the alias rule alone keeps this; the food-market filter is what removes pharmacies")
        let dirk = Chain(id: "dirk", name: "Dirk", aliases: ["Dirk", "Dirk van den Broek"], sellsOnline: true)
        XCTAssertTrue(StoreNameMatcher.matches(name: "Dirk van den Broek", chain: dirk))
    }

    // Wireframe 5: distances in km from where you leave; fixtures put Dirk 1.9 km away.
    func testFixtureDistances() {
        let dirk = FixtureStoreFinder.stores.first { $0.chainID == "dirk" }!
        XCTAssertEqual(dirk.distanceMeters(from: FixtureStoreFinder.origin), 1900)
        let jumbo = FixtureStoreFinder.stores.first { $0.chainID == "jumbo" }!
        XCTAssertEqual(jumbo.distanceMeters(from: FixtureStoreFinder.origin), 1100)
    }
}

@MainActor
final class VerdictFlowTests: XCTestCase {
    private func makeApp(_ arguments: [String] = []) async -> AppModel {
        let options = LaunchOptions.fromProcess(["Loont", "-UITestFixtures", "-ResetState"] + arguments)
        let app = AppModel(options: options)
        await app.refreshStores(force: true)
        return app
    }

    // PRD §2 and wireframe 5: the weekly list is worth a trip to Dirk, against Jumbo, with Lidl named as having no prices.
    func testWeeklyListIsWorthItAtDirk() async throws {
        let app = await makeApp()
        let weekly = try XCTUnwrap(app.listStore.lists().first { $0.name == "Weekly groceries" })
        let result = try XCTUnwrap(VerdictBuilder.build(list: weekly, app: app))
        XCTAssertEqual(result.decision.verdict, .go)
        XCTAssertEqual(result.recommendedChains.map(\.id), ["dirk"])
        XCTAssertGreaterThanOrEqual(result.decision.savingCents, 300)
        XCTAssertEqual(result.noDataChains.map(\.chain.id), ["lidl"])
        XCTAssertEqual(result.recommendedRow?.distanceMeters, 1900)
        XCTAssertEqual(result.usualRow?.distanceMeters, 1100)
        XCTAssertTrue(result.strategiesFooter.contains("Lidl: no prices."))
        let chicken = try XCTUnwrap(result.items.first { $0.item.groupID == "chicken-breast-kg" })
        XCTAssertEqual(chicken.outcome?.comparableAtRecommended, false, "chicken breast is not sold at Dirk in the seed")
        XCTAssertTrue(result.whyLine?.contains("chicken breast 1 kg is not comparable there") ?? false)
        XCTAssertEqual(result.decision.strategies.map(\.kind), [.single, .usual, .split])
    }

    // PRD P0-2: with the lock on, the Aldi house brand is excluded; off, it counts.
    func testBrandLockExcludesSubstitute() async throws {
        let app = await makeApp()
        let weekly = try XCTUnwrap(app.listStore.lists().first { $0.name == "Weekly groceries" })
        let peanut = try XCTUnwrap(weekly.sortedItems.first { $0.groupID == "peanut-butter-350g" })
        XCTAssertTrue(peanut.brandLocked)
        var result = try XCTUnwrap(VerdictBuilder.build(list: weekly, app: app))
        XCTAssertEqual(result.items.first { $0.id == peanut.id }?.outcome?.substituteExcludedByBrandLock, true)
        let aldiLocked = result.row("aldi")?.total.matchedCount ?? 0
        app.listStore.setBrandLock(peanut, locked: false)
        result = try XCTUnwrap(VerdictBuilder.build(list: weekly, app: app))
        XCTAssertEqual(result.row("aldi")?.total.matchedCount, aldiLocked + 1)
    }

    // Wireframe 6: the monthly stock-up stays with Jumbo.
    func testMonthlyListIsNotWorthIt() async throws {
        let app = await makeApp()
        let monthly = try XCTUnwrap(app.listStore.lists().first { $0.name == "Monthly stock-up" })
        let result = try XCTUnwrap(VerdictBuilder.build(list: monthly, app: app))
        XCTAssertEqual(result.decision.verdict, .stay)
        XCTAssertEqual(result.decision.recommended?.chains, ["jumbo"])
        XCTAssertLessThan(result.decision.bestAlternative?.savingCents ?? 0, 300)
    }

    // PRD P0-3 edge: a stale chain is left out and named.
    func testStaleScenarioLeavesPlusOut() async throws {
        let app = await makeApp(["-Scenario", "stale"])
        let weekly = try XCTUnwrap(app.listStore.lists().first { $0.name == "Weekly groceries" })
        let result = try XCTUnwrap(VerdictBuilder.build(list: weekly, app: app))
        XCTAssertEqual(result.staleChains.map(\.chain.id), ["plus"])
        XCTAssertEqual(result.decision.excludedChains["plus"], .stale)
        XCTAssertEqual(result.participatingCount, 4)
    }

    // PRD P0-9: too few comparable items gives no verdict.
    func testTooFewScenarioGivesNoVerdict() async throws {
        let app = await makeApp(["-Scenario", "tooFew"])
        let party = try XCTUnwrap(app.listStore.lists().first { $0.name == "Party" })
        let result = try XCTUnwrap(VerdictBuilder.build(list: party, app: app))
        XCTAssertEqual(result.decision.verdict, .noVerdict)
        XCTAssertTrue(result.decision.reasons.contains(.tooFewComparableItems) || result.decision.reasons.contains(.usualChainUnavailable))
    }

    // Wireframe choice: a saving counts when you say Done, and only at the recommended store.
    func testDoneCountsSavingOnlyAtRecommendedStore() async throws {
        let app = await makeApp()
        let weekly = try XCTUnwrap(app.listStore.lists().first { $0.name == "Weekly groceries" })
        let result = try XCTUnwrap(VerdictBuilder.build(list: weekly, app: app))
        let followed = app.listStore.follow(VerdictBuilder.makeFollowed(result))
        XCTAssertEqual(app.listStore.savedCents(), 0)
        app.listStore.markBought(followed, chainID: "jumbo")
        XCTAssertEqual(app.listStore.savedCents(), 0, "buying at the usual store counts nothing")
        let recommended = try XCTUnwrap(result.decision.recommended?.chains.first)
        app.listStore.markBought(followed, chainID: recommended)
        XCTAssertEqual(app.listStore.savedCents(), result.decision.savingCents)
        let snapshot = InsightsModel.build(app: app)
        XCTAssertEqual(snapshot.savedThisMonthCents, result.decision.savingCents)
        XCTAssertEqual(snapshot.followedThisMonth, 1)
    }

    // PRD P0-14: insights come from the device's own lists and the catalogue.
    func testInsightsFromDemoHistory() async throws {
        let app = await makeApp(["-SeedDemoHistory"])
        let snapshot = InsightsModel.build(app: app)
        XCTAssertEqual(snapshot.weeks.count, 4)
        XCTAssertEqual(snapshot.weeks.filter { $0.storeName == "Dirk" }.count, 3)
        XCTAssertTrue(snapshot.lines.contains { $0.id == "weekly" && String($0.text.characters).contains("3 of the last 4 weeks") })
        XCTAssertTrue(snapshot.lines.contains { $0.id == "regulars" && String($0.text.characters).contains("Jumbo") })
        XCTAssertTrue(snapshot.lines.contains { $0.id == "gap" })
        XCTAssertEqual(snapshot.savedAllTimeCents, 680 + 530 + 410)
    }

    // TECH-RESEARCH §7: the list file is a small versioned JSON with group ids, names and quantities.
    func testListFileRoundTrip() async throws {
        let app = await makeApp()
        let weekly = try XCTUnwrap(app.listStore.lists().first { $0.name == "Weekly groceries" })
        let url = try XCTUnwrap(ListFile.write(weekly))
        let data = try Data(contentsOf: url)
        let file = try JSONDecoder().decode(ListFile.File.self, from: data)
        XCTAssertEqual(file.loont_list_version, 1)
        XCTAssertEqual(file.name, "Weekly groceries")
        XCTAssertEqual(file.items.count, 18)
        XCTAssertEqual(file.items.first { $0.group == "milk-semi-1l" }?.quantity_milli, 2000)
    }
}
