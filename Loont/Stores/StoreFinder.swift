// Stores near the shopper (PRD P0-5, TECH-RESEARCH §6): query MapKit per
// chain by name, keep only food markets, match the name against the chain's
// aliases, sort by distance and keep the nearest few. Cache, and back off when
// MapKit throttles. Behind a seam so Android can bring its own finder.
import CoreLocation
import Foundation
import MapKit

nonisolated struct StoreLocation: Codable, Hashable, Identifiable, Sendable {
    var id: String
    var chainID: String
    var name: String
    var address: String
    var latitude: Double
    var longitude: Double
    /// "mapkit" or "fixture"; the contract stays provider-neutral.
    var provider: String

    var coordinate: CLLocationCoordinate2D { CLLocationCoordinate2D(latitude: latitude, longitude: longitude) }

    /// Straight-line distance in metres, rounded to 100 m.
    func distanceMeters(from origin: CLLocationCoordinate2D) -> Int {
        let here = CLLocation(latitude: origin.latitude, longitude: origin.longitude)
        let there = CLLocation(latitude: latitude, longitude: longitude)
        return Int((here.distance(from: there) / 100).rounded()) * 100
    }
}

protocol StoreFinding: AnyObject {
    func stores(for chain: Chain, near origin: CLLocationCoordinate2D) async throws -> [StoreLocation]
}

nonisolated enum StoreNameMatcher {
    /// Whether a map result's name is a store of the chain. "AH to go" is left out on purpose
    /// (TECH-RESEARCH §6: its range and prices differ and the catalogue has none).
    nonisolated static func matches(name: String, chain: Chain) -> Bool {
        let folded = fold(name)
        if folded.contains("to go") { return false }
        for alias in chain.aliases {
            let a = fold(alias)
            if folded == a || folded.hasPrefix(a + " ") || folded.contains(" " + a + " ") || folded.hasSuffix(" " + a) {
                return true
            }
        }
        return false
    }

    private nonisolated static func fold(_ text: String) -> String {
        text.folding(options: [.diacriticInsensitive, .caseInsensitive], locale: nil).lowercased()
            .replacingOccurrences(of: "[^a-z0-9 ]", with: " ", options: .regularExpression)
            .replacingOccurrences(of: " +", with: " ", options: .regularExpression)
            .trimmingCharacters(in: .whitespaces)
    }
}

final class MapKitStoreFinder: StoreFinding {
    static let keep = 5
    static let radiusMeters: CLLocationDistance = 12_000
    private var throttledUntil: Date?
    private var backoff: TimeInterval = 30

    struct Throttled: Error {}

    func stores(for chain: Chain, near origin: CLLocationCoordinate2D) async throws -> [StoreLocation] {
        if let throttledUntil, throttledUntil > .now { throw Throttled() }
        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = chain.name
        request.region = MKCoordinateRegion(center: origin, latitudinalMeters: MapKitStoreFinder.radiusMeters, longitudinalMeters: MapKitStoreFinder.radiusMeters)
        request.resultTypes = .pointOfInterest
        request.pointOfInterestFilter = MKPointOfInterestFilter(including: [.foodMarket])
        do {
            let response = try await MKLocalSearch(request: request).start()
            backoff = 30
            let found = response.mapItems.compactMap { item -> StoreLocation? in
                guard let name = item.name, StoreNameMatcher.matches(name: name, chain: chain) else { return nil }
                let coordinate = item.placemark.coordinate
                let address = [item.placemark.thoroughfare.map { "\($0) \(item.placemark.subThoroughfare ?? "")".trimmingCharacters(in: .whitespaces) }, item.placemark.locality]
                    .compactMap { $0 }.joined(separator: ", ")
                let id = "mapkit:\(String(format: "%.5f,%.5f", coordinate.latitude, coordinate.longitude))"
                return StoreLocation(id: id, chainID: chain.id, name: name, address: address, latitude: coordinate.latitude, longitude: coordinate.longitude, provider: "mapkit")
            }
            return Array(found.sorted { $0.distanceMeters(from: origin) < $1.distanceMeters(from: origin) }.prefix(MapKitStoreFinder.keep))
        } catch let error as MKError where error.code == .loadingThrottled {
            throttledUntil = Date(timeIntervalSinceNow: backoff)
            backoff = min(backoff * 2, 15 * 60)
            throw Throttled()
        }
    }
}

/// Fixed Amsterdam stores for UI tests and screenshots: the distances the wireframes show.
final class FixtureStoreFinder: StoreFinding {
    nonisolated static let origin = CLLocationCoordinate2D(latitude: 52.3731, longitude: 4.8926)

    static let stores: [StoreLocation] = {
        func place(_ chain: String, _ name: String, _ address: String, km: Double) -> StoreLocation {
            StoreLocation(id: "fixture:\(chain)", chainID: chain, name: name, address: address, latitude: origin.latitude - km / 111.2, longitude: origin.longitude, provider: "fixture")
        }
        return [
            place("dirk", "Dirk", "Ferdinand Bolstraat 1, Amsterdam", km: 1.9),
            place("jumbo", "Jumbo", "Ceintuurbaan 120, Amsterdam", km: 1.1),
            place("ah", "Albert Heijn", "Van Woustraat 148, Amsterdam", km: 1.4),
            place("aldi", "ALDI", "Rijnstraat 65, Amsterdam", km: 2.7),
            place("plus", "PLUS", "Maasstraat 85, Amsterdam", km: 4.5),
            place("lidl", "Lidl", "Europaplein 2, Amsterdam", km: 3.0),
        ]
    }()

    func stores(for chain: Chain, near origin: CLLocationCoordinate2D) async throws -> [StoreLocation] {
        FixtureStoreFinder.stores.filter { $0.chainID == chain.id }
    }
}
