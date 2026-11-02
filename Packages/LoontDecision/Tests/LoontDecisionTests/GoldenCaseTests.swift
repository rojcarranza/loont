// Golden verdict cases: the language-neutral contract every port must pass
// (TECH-RESEARCH section 7; PRD P0-6 to P0-9). Each JSON file under
// Contract/golden is one case. The test fails when the engine disagrees with
// any expected field the case states.
import Foundation
import XCTest
@testable import LoontDecision

struct GoldenCase: Decodable {
    var id: String
    var description: String
    var input: DecisionInput
    var expected: Expected

    struct Expected: Decodable {
        var verdict: Verdict
        var recommendedChains: [String]?
        var savingCents: Int?
        var reasons: [Reason]?
        var excludedChains: [String: ChainExclusion]?
        var splitAdditionalSavingCents: Int?
        var noSplit: Bool?
        var bestAlternative: AlternativeExpectation?
        var noBestAlternative: Bool?
        var strategies: [Strategy]?
        var strategyKinds: [StrategyKind]?
        var chainTotals: [String: ChainTotalExpectation]?
        var items: [String: ItemExpectation]?
        var comparableItemCount: Int?

        enum CodingKeys: String, CodingKey {
            case verdict
            case recommendedChains = "recommended_chains"
            case savingCents = "saving_cents"
            case reasons
            case excludedChains = "excluded_chains"
            case splitAdditionalSavingCents = "split_additional_saving_cents"
            case noSplit = "no_split"
            case bestAlternative = "best_alternative"
            case noBestAlternative = "no_best_alternative"
            case strategies
            case strategyKinds = "strategy_kinds"
            case chainTotals = "chain_totals"
            case items
            case comparableItemCount = "comparable_item_count"
        }
    }

    struct AlternativeExpectation: Decodable {
        var chains: [String]
        var savingCents: Int
        var extraDistanceMeters: Int?
        enum CodingKeys: String, CodingKey {
            case chains
            case savingCents = "saving_cents"
            case extraDistanceMeters = "extra_distance_m"
        }
    }

    struct ChainTotalExpectation: Decodable {
        var totalCents: Int?
        var matchedCount: Int
        var partial: Bool
        var excluded: ChainExclusion?
        enum CodingKeys: String, CodingKey {
            case totalCents = "total_cents"
            case matchedCount = "matched_count"
            case partial, excluded
        }
    }

    struct ItemExpectation: Decodable {
        var comparableAtRecommended: Bool
        var cheaperAtRecommended: Bool
        var substituteExcludedByBrandLock: Bool?
        enum CodingKeys: String, CodingKey {
            case comparableAtRecommended = "comparable_at_recommended"
            case cheaperAtRecommended = "cheaper_at_recommended"
            case substituteExcludedByBrandLock = "substitute_excluded_by_brand_lock"
        }
    }
}

final class GoldenCaseTests: XCTestCase {
    static func loadCases() throws -> [GoldenCase] {
        let folder = try XCTUnwrap(Bundle.module.url(forResource: "golden", withExtension: nil), "golden folder missing from the test bundle")
        let files = try FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil)
            .filter { $0.pathExtension == "json" }
            .sorted { $0.lastPathComponent < $1.lastPathComponent }
        XCTAssertGreaterThanOrEqual(files.count, 10, "expected at least ten golden cases")
        return try files.map { url in
            do {
                return try JSONDecoder().decode(GoldenCase.self, from: Data(contentsOf: url))
            } catch {
                XCTFail("\(url.lastPathComponent): \(error)")
                throw error
            }
        }
    }

    func testEveryGoldenCasePasses() throws {
        for golden in try Self.loadCases() {
            let decision = DecisionEngine.decide(golden.input)
            let e = golden.expected
            let id = golden.id
            XCTAssertEqual(decision.verdict, e.verdict, "\(id): verdict")
            if let chains = e.recommendedChains {
                XCTAssertEqual(decision.recommended?.chains, chains, "\(id): recommended chains")
            }
            if let saving = e.savingCents {
                XCTAssertEqual(decision.savingCents, saving, "\(id): saving")
            }
            if let reasons = e.reasons {
                XCTAssertEqual(Set(decision.reasons), Set(reasons), "\(id): reasons \(decision.reasons)")
                XCTAssertEqual(decision.reasons.count, Set(decision.reasons).count, "\(id): duplicate reasons")
            }
            if let excluded = e.excludedChains {
                XCTAssertEqual(decision.excludedChains, excluded, "\(id): excluded chains")
            }
            if let additional = e.splitAdditionalSavingCents {
                XCTAssertEqual(decision.splitAdditionalSavingCents, additional, "\(id): split additional saving")
            }
            if e.noSplit == true {
                XCTAssertNil(decision.splitAdditionalSavingCents, "\(id): no split expected")
                XCTAssertFalse(decision.strategies.contains { $0.kind == .split }, "\(id): no split strategy expected")
            }
            if let alt = e.bestAlternative {
                XCTAssertEqual(decision.bestAlternative?.chains, alt.chains, "\(id): best alternative chains")
                XCTAssertEqual(decision.bestAlternative?.savingCents, alt.savingCents, "\(id): best alternative saving")
                XCTAssertEqual(decision.bestAlternative?.extraDistanceMeters, alt.extraDistanceMeters, "\(id): best alternative extra distance")
            }
            if e.noBestAlternative == true {
                XCTAssertNil(decision.bestAlternative, "\(id): no best alternative expected")
            }
            if let strategies = e.strategies {
                XCTAssertEqual(decision.strategies, strategies, "\(id): strategies")
            }
            if let kinds = e.strategyKinds {
                XCTAssertEqual(decision.strategies.map(\.kind), kinds, "\(id): strategy kinds")
            }
            if let totals = e.chainTotals {
                for (chain, expected) in totals {
                    guard let actual = decision.chainTotals.first(where: { $0.chain == chain }) else {
                        XCTFail("\(id): no chain total for \(chain)")
                        continue
                    }
                    XCTAssertEqual(actual.totalCents, expected.totalCents, "\(id): \(chain) total")
                    XCTAssertEqual(actual.matchedCount, expected.matchedCount, "\(id): \(chain) matched")
                    XCTAssertEqual(actual.partial, expected.partial, "\(id): \(chain) partial")
                    XCTAssertEqual(actual.excluded, expected.excluded, "\(id): \(chain) exclusion")
                }
            }
            if let items = e.items {
                for (group, expected) in items {
                    guard let actual = decision.items.first(where: { $0.group == group }) else {
                        XCTFail("\(id): no item outcome for \(group)")
                        continue
                    }
                    XCTAssertEqual(actual.comparableAtRecommended, expected.comparableAtRecommended, "\(id): \(group) comparable")
                    XCTAssertEqual(actual.cheaperAtRecommended, expected.cheaperAtRecommended, "\(id): \(group) cheaper")
                    if let dropped = expected.substituteExcludedByBrandLock {
                        XCTAssertEqual(actual.substituteExcludedByBrandLock, dropped, "\(id): \(group) brand lock")
                    }
                }
            }
            if let count = e.comparableItemCount {
                XCTAssertEqual(decision.comparableItemCount, count, "\(id): comparable item count")
            }
        }
    }

    /// The decision is plain data: it must survive a round trip through JSON unchanged,
    /// because the app stores the latest verdict per list and Insights reads it back.
    func testDecisionRoundTripsThroughJSON() throws {
        for golden in try Self.loadCases() {
            let decision = DecisionEngine.decide(golden.input)
            let data = try JSONEncoder().encode(decision)
            let back = try JSONDecoder().decode(Decision.self, from: data)
            XCTAssertEqual(back, decision, golden.id)
        }
    }
}

final class ArithmeticTests: XCTestCase {
    func testLineTotalRoundsHalfUp() {
        XCTAssertEqual(DecisionEngine.lineTotal(cents: 199, quantityMilli: 1500), 299)
        XCTAssertEqual(DecisionEngine.lineTotal(cents: 189, quantityMilli: 1500), 284)
        XCTAssertEqual(DecisionEngine.lineTotal(cents: 119, quantityMilli: 2000), 238)
        XCTAssertEqual(DecisionEngine.lineTotal(cents: 101, quantityMilli: 500), 51)
    }

    func testCombinationsCoverEverySet() {
        let chains = ["a", "b", "c", "d"]
        XCTAssertEqual(DecisionEngine.combinations(of: chains, size: 1).count, 4)
        XCTAssertEqual(DecisionEngine.combinations(of: chains, size: 2).count, 6)
        XCTAssertEqual(DecisionEngine.combinations(of: chains, size: 3).count, 4)
        XCTAssertEqual(DecisionEngine.combinations(of: chains, size: 5), [])
    }

    func testCoverageShare() {
        XCTAssertTrue(DecisionEngine.meetsCoverage(3, of: 4, percent: 60))
        XCTAssertFalse(DecisionEngine.meetsCoverage(2, of: 4, percent: 60))
        XCTAssertTrue(DecisionEngine.meetsCoverage(3, of: 5, percent: 60))
        XCTAssertFalse(DecisionEngine.meetsCoverage(5, of: 18, percent: 60))
    }
}
