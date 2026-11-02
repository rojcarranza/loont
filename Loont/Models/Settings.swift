// Every number the verdict uses is the shopper's own (wireframe 10). Kept in
// UserDefaults; a fixture suite points it at its own domain.
import CoreLocation
import Foundation
import Observation

nonisolated enum LeaveFrom: String, Codable, CaseIterable, Sendable {
    case current, home
}

@Observable
final class Settings {
    static let defaultThresholdCents = 300
    static let defaultMaxStores = 2
    static let thresholdStepCents = 50
    static let thresholdRange = 50...2000
    static let maxStoresRange = 1...3

    private let defaults: UserDefaults

    var usualChainID: String { didSet { defaults.set(usualChainID, forKey: Key.usualChain) } }
    var thresholdCents: Int { didSet { defaults.set(thresholdCents, forKey: Key.threshold) } }
    var maxStores: Int { didSet { defaults.set(maxStores, forKey: Key.maxStores) } }
    var leaveFrom: LeaveFrom { didSet { defaults.set(leaveFrom.rawValue, forKey: Key.leaveFrom) } }
    var homeAddress: String { didSet { defaults.set(homeAddress, forKey: Key.homeAddress) } }
    var homeCoordinate: CLLocationCoordinate2D? {
        didSet {
            if let homeCoordinate {
                defaults.set([homeCoordinate.latitude, homeCoordinate.longitude], forKey: Key.homeCoordinate)
            } else {
                defaults.removeObject(forKey: Key.homeCoordinate)
            }
        }
    }
    var setupComplete: Bool { didSet { defaults.set(setupComplete, forKey: Key.setupComplete) } }
    /// Chain id to the store id the shopper picked by hand in "Stores near you".
    var manualStores: [String: String] { didSet { defaults.set(manualStores, forKey: Key.manualStores) } }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        usualChainID = defaults.string(forKey: Key.usualChain) ?? "jumbo"
        let threshold = defaults.integer(forKey: Key.threshold)
        thresholdCents = threshold == 0 ? Settings.defaultThresholdCents : threshold
        let stores = defaults.integer(forKey: Key.maxStores)
        maxStores = stores == 0 ? Settings.defaultMaxStores : stores
        leaveFrom = LeaveFrom(rawValue: defaults.string(forKey: Key.leaveFrom) ?? "") ?? .current
        homeAddress = defaults.string(forKey: Key.homeAddress) ?? ""
        if let pair = defaults.array(forKey: Key.homeCoordinate) as? [Double], pair.count == 2 {
            homeCoordinate = CLLocationCoordinate2D(latitude: pair[0], longitude: pair[1])
        } else {
            homeCoordinate = nil
        }
        setupComplete = defaults.bool(forKey: Key.setupComplete)
        manualStores = defaults.dictionary(forKey: Key.manualStores) as? [String: String] ?? [:]
    }

    func reset() {
        for key in Key.all { defaults.removeObject(forKey: key) }
        usualChainID = "jumbo"
        thresholdCents = Settings.defaultThresholdCents
        maxStores = Settings.defaultMaxStores
        leaveFrom = .current
        homeAddress = ""
        homeCoordinate = nil
        setupComplete = false
        manualStores = [:]
    }

    private enum Key {
        static let usualChain = "usualChain"
        static let threshold = "thresholdCents"
        static let maxStores = "maxStores"
        static let leaveFrom = "leaveFrom"
        static let homeAddress = "homeAddress"
        static let homeCoordinate = "homeCoordinate"
        static let setupComplete = "setupComplete"
        static let manualStores = "manualStores"
        static let all = [usualChain, threshold, maxStores, leaveFrom, homeAddress, homeCoordinate, setupComplete, manualStores]
    }
}
