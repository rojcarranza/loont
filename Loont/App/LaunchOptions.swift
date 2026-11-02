// Launch arguments for tests, fixtures and screenshots (TECH-RESEARCH §9):
//   -UITestFixtures   in-memory lists, fixed stores and origin, sample lists
//   -ResetState       wipe settings, lists and the catalogue first
//   -SeedDemoHistory  followed verdicts over the last four weeks for Insights
//   -Scenario <name>  fresh (default) | stale | noPrices | tooFew | empty
//   -StartAt setup    show the set-up even when it was completed
import Foundation

nonisolated enum Scenario: String, Sendable {
    /// Every chain fresh except Lidl, which has no prices (as the wireframes show).
    case fresh
    /// Plus fetched three days ago: "Prices out of date".
    case stale
    /// No catalogue installed: "No prices yet · Fetch now".
    case noPrices
    /// A list with too few comparable items: "Too few to compare".
    case tooFew
    /// No lists, no history.
    case empty
}

nonisolated struct LaunchOptions: Sendable {
    var uiTestFixtures = false
    var resetState = false
    var seedDemoHistory = false
    var scenario: Scenario = .fresh
    var startAtSetup = false

    static func fromProcess(_ arguments: [String] = CommandLine.arguments) -> LaunchOptions {
        var options = LaunchOptions()
        options.uiTestFixtures = arguments.contains("-UITestFixtures")
        options.resetState = arguments.contains("-ResetState")
        options.seedDemoHistory = arguments.contains("-SeedDemoHistory")
        if let index = arguments.firstIndex(of: "-Scenario"), index + 1 < arguments.count {
            options.scenario = Scenario(rawValue: arguments[index + 1]) ?? .fresh
        }
        if let index = arguments.firstIndex(of: "-StartAt"), index + 1 < arguments.count {
            options.startAtSetup = arguments[index + 1] == "setup"
        }
        return options
    }
}
