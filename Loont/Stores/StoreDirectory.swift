// The stores near the shopper per chain, with distances in km from where they
// leave. Refreshes when the origin moves, keeps a 24-hour cache on disk, and
// lets the shopper pick another store by hand.
import CoreLocation
import Foundation
import Observation

@Observable
final class StoreDirectory {
    nonisolated struct Cache: Codable, Sendable {
        var originLatitude: Double
        var originLongitude: Double
        var fetchedAt: Date
        var stores: [String: [StoreLocation]]
        var failed: [String]
    }

    private(set) var origin: CLLocationCoordinate2D?
    private(set) var originLabel: String?
    /// Nearest stores per chain id, nearest first.
    private(set) var nearest: [String: [StoreLocation]] = [:]
    /// Chains whose search failed on the last refresh.
    private(set) var failedChains: Set<String> = []
    private(set) var isRefreshing = false
    private(set) var lastRefresh: Date?
    private(set) var lastError: String?

    private let finder: any StoreFinding
    private let locations: any LocationProviding
    private let cacheURL: URL
    static let cacheLifetime: TimeInterval = 24 * 60 * 60

    init(finder: any StoreFinding, locations: any LocationProviding, cacheURL: URL) {
        self.finder = finder
        self.locations = locations
        self.cacheURL = cacheURL
        loadCache()
    }

    // MARK: Answers

    func stores(for chainID: String) -> [StoreLocation] { nearest[chainID] ?? [] }

    func chosenStore(for chainID: String, manual: [String: String]) -> StoreLocation? {
        let candidates = stores(for: chainID)
        if let pick = manual[chainID], let store = candidates.first(where: { $0.id == pick }) { return store }
        return candidates.first
    }

    func distanceMeters(to chainID: String, manual: [String: String]) -> Int? {
        guard let origin, let store = chosenStore(for: chainID, manual: manual) else { return nil }
        return store.distanceMeters(from: origin)
    }

    var foundCount: Int { nearest.values.reduce(0) { $0 + $1.count } }

    // MARK: Refresh

    /// Resolves the origin from the settings and searches every chain, unless the cache is fresh and close.
    func refresh(chains: [Chain], settings: Settings, force: Bool = false) async {
        guard !isRefreshing else { return }
        isRefreshing = true
        defer { isRefreshing = false }
        do {
            let (coordinate, label) = try await resolveOrigin(settings: settings)
            origin = coordinate
            originLabel = label
            if !force, let lastRefresh, Date.now.timeIntervalSince(lastRefresh) < StoreDirectory.cacheLifetime, cachedOriginIsClose(to: coordinate), !nearest.isEmpty {
                return
            }
            var found: [String: [StoreLocation]] = [:]
            var failed: Set<String> = []
            for chain in chains {
                do {
                    found[chain.id] = try await finder.stores(for: chain, near: coordinate).sorted { $0.distanceMeters(from: coordinate) < $1.distanceMeters(from: coordinate) }
                } catch {
                    failed.insert(chain.id)
                    if let kept = nearest[chain.id] { found[chain.id] = kept }
                }
            }
            nearest = found
            failedChains = failed
            lastRefresh = .now
            lastError = failed.isEmpty ? nil : String(localized: "Some stores could not be looked up. Try again later.")
            saveCache()
        } catch {
            lastError = String(localized: "Loont could not find where you leave from. Set a home address in Settings.")
        }
    }

    private func resolveOrigin(settings: Settings) async throws -> (CLLocationCoordinate2D, String) {
        switch settings.leaveFrom {
        case .home:
            if let coordinate = settings.homeCoordinate { return (coordinate, settings.homeAddress) }
            guard !settings.homeAddress.isEmpty else { throw LocationProvider.Unavailable() }
            let (coordinate, label) = try await locations.geocode(address: settings.homeAddress)
            settings.homeCoordinate = coordinate
            if settings.homeAddress != label, !label.isEmpty { settings.homeAddress = label }
            return (coordinate, label)
        case .current:
            do {
                return (try await locations.currentLocation(), String(localized: "your current location"))
            } catch {
                if let coordinate = settings.homeCoordinate { return (coordinate, settings.homeAddress) }
                throw error
            }
        }
    }

    private func cachedOriginIsClose(to coordinate: CLLocationCoordinate2D) -> Bool {
        guard let cached = try? JSONDecoder().decode(Cache.self, from: Data(contentsOf: cacheURL)) else { return false }
        let a = CLLocation(latitude: cached.originLatitude, longitude: cached.originLongitude)
        let b = CLLocation(latitude: coordinate.latitude, longitude: coordinate.longitude)
        return a.distance(from: b) < 500
    }

    private func loadCache() {
        guard let cache = try? JSONDecoder().decode(Cache.self, from: Data(contentsOf: cacheURL)) else { return }
        nearest = cache.stores
        failedChains = Set(cache.failed)
        lastRefresh = cache.fetchedAt
        origin = CLLocationCoordinate2D(latitude: cache.originLatitude, longitude: cache.originLongitude)
    }

    private func saveCache() {
        guard let origin, let lastRefresh else { return }
        let cache = Cache(originLatitude: origin.latitude, originLongitude: origin.longitude, fetchedAt: lastRefresh, stores: nearest, failed: Array(failedChains))
        try? FileManager.default.createDirectory(at: cacheURL.deletingLastPathComponent(), withIntermediateDirectories: true)
        try? JSONEncoder().encode(cache).write(to: cacheURL, options: .atomic)
        var values = URLResourceValues()
        values.isExcludedFromBackup = true
        var url = cacheURL
        try? url.setResourceValues(values)
    }

    func clearCache() {
        nearest = [:]
        failedChains = []
        lastRefresh = nil
        try? FileManager.default.removeItem(at: cacheURL)
    }
}
