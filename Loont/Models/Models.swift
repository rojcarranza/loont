// Lists, items and followed verdicts in SwiftData (PRD §platform). Every
// attribute has a default and every relationship is optional so the same
// schema can move to the private CloudKit database later without a migration.
// Decision data stays plain: the @Model types never leave the ListStore.
import Foundation
import SwiftData

@Model
final class GroceryList {
    var id: UUID = UUID()
    var name: String = ""
    var createdAt: Date = Date()
    var updatedAt: Date = Date()
    /// "go", "stay" or "no_verdict" after the last "Is it worth it?".
    var lastVerdictKind: String?
    var lastVerdictStoreName: String?
    var lastVerdictAt: Date?
    @Relationship(deleteRule: .cascade, inverse: \ListItem.list) var items: [ListItem]? = []

    init(name: String, createdAt: Date = .now) {
        self.name = name
        self.createdAt = createdAt
        self.updatedAt = createdAt
    }

    var sortedItems: [ListItem] {
        (items ?? []).sorted { ($0.sortOrder, $0.name) < ($1.sortOrder, $1.name) }
    }
    var itemCount: Int { items?.count ?? 0 }
}

@Model
final class ListItem {
    var id: UUID = UUID()
    /// Chain-neutral product group id from the catalogue.
    var groupID: String = ""
    /// English group name as the list shows it, e.g. "Semi-skimmed milk 1 L".
    var name: String = ""
    /// Dutch name as the chains sell it, e.g. "Halfvolle melk".
    var hint: String?
    /// "×" for pieces, "kg" for weight.
    var unit: String = "×"
    var stepMilli: Int = 1000
    var quantityMilli: Int = 1000
    var brandLocked: Bool = false
    /// The brand the lock holds to, when the group is branded.
    var brandName: String?
    var sortOrder: Int = 0
    var list: GroceryList?

    init(groupID: String, name: String, hint: String?, unit: String, stepMilli: Int, quantityMilli: Int, brandName: String?, sortOrder: Int) {
        self.groupID = groupID
        self.name = name
        self.hint = hint
        self.unit = unit
        self.stepMilli = stepMilli
        self.quantityMilli = quantityMilli
        self.brandName = brandName
        self.sortOrder = sortOrder
    }
}

/// A verdict the shopper followed; its saving counts once they tap
/// "Done, I bought at X" on the Buy screen (wireframe choice: a saving counts on Done).
@Model
final class FollowedVerdict {
    var id: UUID = UUID()
    var listID: UUID?
    var listName: String = ""
    var decidedAt: Date = Date()
    /// "go", "stay" or "no_verdict".
    var verdictKind: String = "go"
    var recommendedChainIDs: [String] = []
    var recommendedStoreName: String = ""
    var usualChainID: String = ""
    var usualStoreName: String = ""
    var totalRecommendedCents: Int = 0
    var totalUsualCents: Int = 0
    var savingCents: Int = 0
    var extraDistanceMeters: Int?
    var itemCount: Int = 0
    var comparableCount: Int = 0
    /// The cheapest single store that day, for "cheapest for your weekly shop".
    var cheapestChainID: String?
    var cheapestStoreName: String?
    var cheapestSavingCents: Int?
    var boughtAt: Date?
    var boughtChainID: String?
    /// What Insights counts: the saving when the shopper bought at the recommended store, else 0.
    var countedSavingCents: Int = 0

    init(listID: UUID?, listName: String, decidedAt: Date = .now) {
        self.listID = listID
        self.listName = listName
        self.decidedAt = decidedAt
    }

    var isBought: Bool { boughtAt != nil }
}

enum LoontSchema {
    static let models: [any PersistentModel.Type] = [GroceryList.self, ListItem.self, FollowedVerdict.self]

    /// The app's container: on disk in Application Support, or in memory for tests and fixtures.
    static func makeContainer(inMemory: Bool, directory: URL) throws -> ModelContainer {
        let schema = Schema(models)
        let configuration: ModelConfiguration
        if inMemory {
            configuration = ModelConfiguration("Loont", schema: schema, isStoredInMemoryOnly: true, cloudKitDatabase: .none)
        } else {
            try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
            configuration = ModelConfiguration("Loont", schema: schema, url: directory.appendingPathComponent("Loont.store"), cloudKitDatabase: .none)
        }
        return try ModelContainer(for: schema, configurations: [configuration])
    }
}
