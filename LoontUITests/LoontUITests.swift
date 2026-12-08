// The weekly path (docs/ux/DESIGN.md): set-up once, build the list, ask, get a
// verdict, buy, see the saving and the insights grow. Source of each test:
// PRD P0 items and the agreed wireframes; the fixtures stand in for the daily
// catalogue with made-up prices and fixed Amsterdam stores.
import XCTest

final class LoontUITests: XCTestCase {
    private var app: XCUIApplication!
    private var shotDirectory: URL?
    private var shotIndex = 0

    override func setUpWithError() throws {
        continueAfterFailure = false
        if let dir = ProcessInfo.processInfo.environment["LOONT_SCREENSHOT_DIR"], !dir.isEmpty {
            shotDirectory = URL(fileURLWithPath: dir)
            try FileManager.default.createDirectory(at: shotDirectory!, withIntermediateDirectories: true)
        }
    }

    /// A picture of the screen at the moment a check fails, beside the journey's own pictures.
    override func record(_ issue: XCTIssue) {
        if app != nil { shoot("failure-\(name.split(separator: " ").last.map(String.init)?.trimmingCharacters(in: CharacterSet(charactersIn: "]")) ?? "test")") }
        super.record(issue)
    }

    /// Waits for a pushed screen by its title, which iOS 26 exposes as text rather than as the bar's name.
    private func waitTitle(_ title: String, file: StaticString = #filePath, line: UInt = #line) {
        wait(app.staticTexts[title].firstMatch, file: file, line: line)
    }

    private func launch(_ arguments: [String]) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = ["-UITestFixtures", "-ResetState"] + arguments
        // xcodebuild starts the app with OS_ACTIVITY_DT_MODE, which copies every os_log line,
        // XCTest's own query logging included, to a 1 KB console buffer that xcodebuild drains
        // on its main thread. When that thread is busy, the app blocks mid-query and every
        // query times out (issue #10). Any value of OS_ACTIVITY_DT_MODE keeps the copy on, so
        // logging is switched off in the app under test instead.
        app.launchEnvironment["OS_ACTIVITY_MODE"] = "disable"
        app.launch()
        self.app = app
        return app
    }

    /// Saves a full-screen picture to the evidence folder when one is configured, and attaches it to the test either way.
    private func shoot(_ name: String) {
        let shot = XCUIScreen.main.screenshot()
        let attachment = XCTAttachment(screenshot: shot)
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
        guard let shotDirectory else { return }
        shotIndex += 1
        try? shot.pngRepresentation.write(to: shotDirectory.appendingPathComponent(String(format: "%02d-%@.png", shotIndex, name)))
    }

    /// Finds an element by its identifier whatever its type: rows are buttons, notices and cards are groups.
    private func el(_ id: String) -> XCUIElement {
        app.descendants(matching: .any)[id].firstMatch
    }

    private func wait(_ element: XCUIElement, _ seconds: TimeInterval = 8, file: StaticString = #filePath, line: UInt = #line) {
        XCTAssertTrue(element.waitForExistence(timeout: seconds), "\(element) did not appear", file: file, line: line)
    }

    private func tapTab(_ id: String) {
        let button = app.tabBars.buttons[id].exists ? app.tabBars.buttons[id] : app.buttons[id]
        if button.exists { button.tap(); return }
        // iOS 26 tab bars expose the labels rather than identifiers; the iPad draws the bar at the top, outside any tab bar element.
        let label = ["tab-insights": "Insights", "tab-groceries": "Groceries", "tab-settings": "Settings"][id] ?? id
        if app.tabBars.buttons[label].exists { app.tabBars.buttons[label].tap(); return }
        let anywhere = app.descendants(matching: .any).matching(NSPredicate(format: "label == %@ AND (elementType == %d OR elementType == %d)", label, XCUIElement.ElementType.button.rawValue, XCUIElement.ElementType.staticText.rawValue)).firstMatch
        anywhere.tap()
    }

    private func scrollTo(_ element: XCUIElement, in container: XCUIElement? = nil, attempts: Int = 6) {
        let scroller = container ?? app.scrollViews.firstMatch
        var tries = 0
        while (!element.exists || !element.isHittable) && tries < attempts {
            scroller.swipeUp(velocity: .slow)
            tries += 1
        }
    }

    // MARK: Set-up (PRD P0-5, wireframe 1)

    func testSetupTwoQuestionsThenIn() {
        let app = launch(["-StartAt", "setup"])
        wait(app.staticTexts["setup-title"])
        XCTAssertTrue(el("setup-chain-jumbo").exists, "the usual-store question is the first one")
        shoot("setup")
        el("setup-more-stores").tap()
        wait(el("setup-chain-dirk"))
        el("setup-chain-ah").tap()
        el("setup-leave-home").tap()
        let field = app.textFields["setup-home-address"]
        wait(field)
        field.tap()
        field.typeText("Keizersgracht 1, Amsterdam")
        shoot("setup-filled")
        app.buttons["setup-done"].tap()
        wait(el("saved-this-month"))
        tapTab("tab-settings")
        wait(app.staticTexts["Albert Heijn"])
        XCTAssertTrue(el("settings-leave-from").label.contains("Home"), "leaves from home after set-up")
    }

    // MARK: The weekly path (PRD §7 flow, wireframes 2 to 7)

    func testWeeklyJourneyFromListToCountedSaving() {
        let app = launch(["-SeedDemoHistory"])
        wait(el("saved-this-month"))
        let heroBefore = el("saved-this-month").label
        shoot("insights")

        tapTab("tab-groceries")
        wait(app.staticTexts["Weekly groceries"])
        shoot("groceries")
        el("list-row-Weekly groceries").tap()

        wait(app.textFields["product-search"])
        XCTAssertTrue(app.staticTexts["Semi-skimmed milk 1 L"].exists)
        shoot("list")

        // Quantity: milk from 2 × to 3 ×, then back.
        el("item-row-milk-semi-1l").tap()
        wait(app.buttons["quantity-plus"])
        shoot("list-quantity")
        app.buttons["quantity-plus"].tap()
        XCTAssertEqual(app.staticTexts["quantity-value"].label, "3\u{00A0}×")
        app.buttons["quantity-minus"].tap()
        app.buttons["quantity-done"].tap()

        // The item screen: brand lock and the match per store.
        el("item-row-peanut-butter-350g").tap()
        wait(app.buttons["open-item"])
        app.buttons["open-item"].tap()
        wait(el("brand-lock"))
        XCTAssertTrue(app.staticTexts["excluded by the brand lock"].exists, "Aldi's house brand is excluded while the lock is on")
        shoot("item")
        app.navigationBars.buttons.element(boundBy: 0).tap()

        // Search and add.
        let search = app.textFields["product-search"]
        wait(search)
        search.tap()
        search.typeText("rijst")
        wait(el("search-result-rice-1kg"))
        shoot("list-search")
        el("search-result-rice-1kg").tap()
        wait(app.staticTexts["Rice 1 kg"])

        // The verdict.
        app.buttons["ask-verdict"].tap()
        wait(el("verdict-headline"))
        XCTAssertTrue(el("verdict-headline").label.hasPrefix("Worth it."), el("verdict-headline").label)
        XCTAssertTrue(app.staticTexts["Lidl: no prices."].exists || app.staticTexts.matching(NSPredicate(format: "label CONTAINS 'Lidl: no prices'")).firstMatch.exists)
        shoot("verdict-worth-it")
        scrollTo(app.buttons["compare-per-store"])
        shoot("verdict-worth-it-strategies")
        app.buttons["compare-per-store"].tap()
        wait(el("store-bar-dirk"))
        shoot("compare")
        app.buttons["Full totals only"].tap()
        shoot("compare-full")
        app.buttons["per-item"].tap()
        wait(el("per-item-milk-semi-1l"))
        shoot("per-item")
        app.navigationBars.buttons.element(boundBy: 0).tap()
        app.navigationBars.buttons.element(boundBy: 0).tap()

        wait(app.buttons["follow-verdict"])
        app.buttons["follow-verdict"].tap()
        wait(app.buttons["start-checklist"])
        XCTAssertTrue(app.staticTexts["Loont never takes a payment or stores a card."].exists)
        shoot("buy")
        app.buttons["start-checklist"].tap()
        wait(el("check-milk-semi-1l"))
        el("check-milk-semi-1l").tap()
        el("check-bananas-kg").tap()
        XCTAssertTrue(app.staticTexts["checklist-progress"].label.hasPrefix("2 of"))
        shoot("checklist")
        app.buttons["back-to-buy"].tap()
        wait(app.buttons["buy-done"])
        app.buttons["buy-done"].tap()

        // Back on Insights, the saving counts.
        wait(el("saved-this-month"))
        let heroAfter = el("saved-this-month").label
        XCTAssertNotEqual(heroBefore, heroAfter, "Done counts the saving in Insights")
        XCTAssertNotEqual(heroAfter, "€\u{00A0}0.00")
        shoot("insights-after")
        el("all-followed").tap()
        waitTitle("Followed verdicts")
        shoot("followed")
    }

    // MARK: The honest no (PRD §2, wireframe 6)

    func testNotWorthItStaysWithUsualStore() {
        let app = launch([])
        wait(el("saved-this-month"))
        tapTab("tab-groceries")
        wait(app.staticTexts["Monthly stock-up"])
        el("list-row-Monthly stock-up").tap()
        wait(app.buttons["ask-verdict"])
        app.buttons["ask-verdict"].tap()
        wait(el("verdict-headline"))
        XCTAssertTrue(el("verdict-headline").label.hasPrefix("Not worth it."), el("verdict-headline").label)
        XCTAssertTrue(app.staticTexts["No saving worth a trip today. Change your threshold in Settings."].exists)
        shoot("verdict-not-worth-it")
        wait(app.buttons["buy-at-usual"])
        XCTAssertTrue(app.staticTexts["Does not count as a saving in Insights"].exists)
    }

    // MARK: Edge states (PRD P0-3, P0-9; wireframe edge cards)

    func testStaleChainIsLeftOutAndNamed() {
        let app = launch(["-Scenario", "stale"])
        wait(el("saved-this-month"))
        tapTab("tab-groceries")
        wait(app.staticTexts["Weekly groceries"])
        el("list-row-Weekly groceries").tap()
        wait(app.buttons["ask-verdict"])
        app.buttons["ask-verdict"].tap()
        wait(el("verdict-headline"))
        scrollTo(el("stale-notice"))
        wait(el("stale-notice"))
        XCTAssertTrue(app.staticTexts["Prices out of date"].exists)
        shoot("verdict-stale")
    }

    func testNoPricesYetOffersFetch() {
        let app = launch(["-Scenario", "noPrices"])
        wait(el("no-prices-notice"))
        XCTAssertTrue(app.staticTexts["No prices yet"].exists)
        shoot("insights-no-prices")
        app.buttons["Fetch now"].firstMatch.tap()
        wait(el("price-age"), 15)
        XCTAssertFalse(el("no-prices-notice").exists)
    }

    func testTooFewComparableGivesNoVerdict() {
        let app = launch(["-Scenario", "tooFew"])
        wait(el("saved-this-month"))
        tapTab("tab-groceries")
        wait(app.staticTexts["Party"])
        el("list-row-Party").tap()
        wait(app.buttons["ask-verdict"])
        app.buttons["ask-verdict"].tap()
        wait(el("too-few-notice"))
        XCTAssertTrue(app.staticTexts["Too few to compare"].exists)
        XCTAssertFalse(el("verdict-headline").exists, "no verdict, rather than a guess")
        shoot("verdict-too-few")
    }

    // MARK: Settings (PRD P0-6, wireframe 10)

    func testSettingsStepThresholdAndStores() {
        let app = launch([])
        wait(el("saved-this-month"))
        tapTab("tab-settings")
        wait(app.staticTexts["threshold-value"])
        XCTAssertEqual(app.staticTexts["threshold-value"].label, "€\u{00A0}3")
        shoot("settings")
        app.buttons["threshold-plus"].tap()
        XCTAssertEqual(app.staticTexts["threshold-value"].label, "€\u{00A0}3.50")
        app.buttons["max-stores-minus"].tap()
        XCTAssertEqual(app.staticTexts["max-stores-value"].label, "1")
        el("settings-stores").tap()
        waitTitle("Stores near you")
        wait(app.staticTexts["Ferdinand Bolstraat 1, Amsterdam"])
        shoot("settings-stores")
        app.navigationBars.buttons.element(boundBy: 0).tap()
        el("settings-about").tap()
        waitTitle("About prices and sources")
        shoot("settings-about")
        app.navigationBars.buttons.element(boundBy: 0).tap()
        el("settings-usual-store").tap()
        waitTitle("Usual store")
        shoot("settings-usual")
    }

    func testEmptyStartNewListToVerdict() {
        let app = launch(["-Scenario", "empty"])
        wait(el("saved-this-month"))
        shoot("insights-empty")
        tapTab("tab-groceries")
        wait(app.staticTexts["No lists yet"])
        shoot("groceries-empty")
        app.buttons["new-list"].tap()
        let alert = app.alerts.firstMatch
        wait(alert)
        alert.textFields.firstMatch.typeText("Party")
        alert.buttons["Create"].tap()
        let search = app.textFields["product-search"]
        wait(search)
        search.tap()
        search.typeText("melk")
        wait(el("search-result-milk-semi-1l"))
        el("search-result-milk-semi-1l").tap()
        search.tap()
        search.typeText("brood")
        wait(el("search-result-wholemeal-bread"))
        el("search-result-wholemeal-bread").tap()
        wait(app.buttons["ask-verdict"])
        app.buttons["ask-verdict"].tap()
        wait(el("verdict-headline"), 8)
    }
}
