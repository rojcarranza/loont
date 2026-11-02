// The seam between the screens and SwiftData (TECH-RESEARCH §8): screens
// mutate lists and record verdicts only through here, and the insights read
// plain values back.
import Foundation
import SwiftData

@Observable
final class ListStore {
    let context: ModelContext

    init(context: ModelContext) {
        self.context = context
    }

    // MARK: Lists

    /// Bumped on every save, and read by every fetch, so a view that fetches re-renders after a change.
    private(set) var changeCount = 0

    func lists() -> [GroceryList] {
        _ = changeCount
        let descriptor = FetchDescriptor<GroceryList>(sortBy: [SortDescriptor(\.updatedAt, order: .reverse)])
        return (try? context.fetch(descriptor)) ?? []
    }

    func list(id: UUID) -> GroceryList? {
        _ = changeCount
        var descriptor = FetchDescriptor<GroceryList>(predicate: #Predicate { $0.id == id })
        descriptor.fetchLimit = 1
        return try? context.fetch(descriptor).first
    }

    @discardableResult
    func createList(name: String, createdAt: Date = .now) -> GroceryList {
        let list = GroceryList(name: name, createdAt: createdAt)
        context.insert(list)
        save()
        return list
    }

    /// "Reuse": a fresh copy of an earlier list, dated today.
    @discardableResult
    func duplicate(_ source: GroceryList, name: String? = nil) -> GroceryList {
        let copy = GroceryList(name: name ?? source.name)
        context.insert(copy)
        for item in source.sortedItems {
            let new = ListItem(groupID: item.groupID, name: item.name, hint: item.hint, unit: item.unit, stepMilli: item.stepMilli, quantityMilli: item.quantityMilli, brandName: item.brandName, sortOrder: item.sortOrder)
            new.brandLocked = item.brandLocked
            new.list = copy
            context.insert(new)
        }
        save()
        return copy
    }

    func rename(_ list: GroceryList, to name: String) {
        list.name = name
        touch(list)
    }

    func delete(_ list: GroceryList) {
        context.delete(list)
        save()
    }

    // MARK: Items

    @discardableResult
    func addItem(to list: GroceryList, group: ProductGroup, brandName: String?, quantityMilli: Int? = nil) -> ListItem {
        if let existing = list.sortedItems.first(where: { $0.groupID == group.id }) {
            existing.quantityMilli += group.stepMilli
            touch(list)
            return existing
        }
        let order = (list.sortedItems.last?.sortOrder ?? -1) + 1
        let item = ListItem(groupID: group.id, name: group.name, hint: group.hint, unit: group.unit, stepMilli: group.stepMilli, quantityMilli: quantityMilli ?? group.defaultMilli, brandName: brandName, sortOrder: order)
        item.list = list
        context.insert(item)
        touch(list)
        return item
    }

    func setQuantity(_ item: ListItem, milli: Int) {
        item.quantityMilli = max(0, milli)
        if let list = item.list { touch(list) } else { save() }
    }

    func setBrandLock(_ item: ListItem, locked: Bool) {
        item.brandLocked = locked
        if let list = item.list { touch(list) } else { save() }
    }

    func replaceGroup(of item: ListItem, with group: ProductGroup, brandName: String?) {
        item.groupID = group.id
        item.name = group.name
        item.hint = group.hint
        item.unit = group.unit
        item.stepMilli = group.stepMilli
        item.brandName = brandName
        if let list = item.list { touch(list) } else { save() }
    }

    func remove(_ item: ListItem) {
        let list = item.list
        context.delete(item)
        if let list { touch(list) } else { save() }
    }

    // MARK: Verdicts

    func recordVerdict(for list: GroceryList, kind: String, storeName: String?, at date: Date = .now) {
        list.lastVerdictKind = kind
        list.lastVerdictStoreName = storeName
        list.lastVerdictAt = date
        save()
    }

    @discardableResult
    func follow(_ verdict: FollowedVerdict) -> FollowedVerdict {
        context.insert(verdict)
        save()
        return verdict
    }

    /// "Done, I bought at X": counts the saving only when X is the recommended store of a "worth it" verdict.
    func markBought(_ verdict: FollowedVerdict, chainID: String, at date: Date = .now) {
        verdict.boughtAt = date
        verdict.boughtChainID = chainID
        let counts = verdict.verdictKind == "go" && verdict.recommendedChainIDs.contains(chainID)
        verdict.countedSavingCents = counts ? max(0, verdict.savingCents) : 0
        save()
    }

    func followedVerdicts() -> [FollowedVerdict] {
        _ = changeCount
        let descriptor = FetchDescriptor<FollowedVerdict>(sortBy: [SortDescriptor(\.decidedAt, order: .reverse)])
        return (try? context.fetch(descriptor)) ?? []
    }

    func boughtVerdicts(inMonthOf date: Date, calendar: Calendar = .current) -> [FollowedVerdict] {
        followedVerdicts().filter { verdict in
            guard let bought = verdict.boughtAt else { return false }
            return calendar.isDate(bought, equalTo: date, toGranularity: .month)
        }
        .sorted { ($0.boughtAt ?? .distantPast) < ($1.boughtAt ?? .distantPast) }
    }

    func savedCents(inMonthOf date: Date = .now) -> Int {
        boughtVerdicts(inMonthOf: date).reduce(0) { $0 + $1.countedSavingCents }
    }

    func savedCentsAllTime() -> Int {
        followedVerdicts().reduce(0) { $0 + $1.countedSavingCents }
    }

    func firstFollowedDate() -> Date? {
        followedVerdicts().map(\.decidedAt).min()
    }

    // MARK: Plumbing

    func deleteEverything() {
        for verdict in followedVerdicts() { context.delete(verdict) }
        for list in lists() { context.delete(list) }
        save()
    }

    private func touch(_ list: GroceryList) {
        list.updatedAt = .now
        save()
    }

    func save() {
        do { try context.save() } catch { assertionFailure("SwiftData save failed: \(error)") }
        changeCount += 1
    }
}
