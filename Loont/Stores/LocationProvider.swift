// Where the shopper leaves from: the current location, asked for on request,
// or the home address geocoded once. The coordinate never leaves the device.
import CoreLocation
import Foundation

protocol LocationProviding: AnyObject {
    var authorizationDenied: Bool { get }
    func currentLocation() async throws -> CLLocationCoordinate2D
    func geocode(address: String) async throws -> (CLLocationCoordinate2D, String)
}

final class LocationProvider: NSObject, LocationProviding, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    private var continuation: CheckedContinuation<CLLocationCoordinate2D, Error>?
    private var authorizationContinuation: CheckedContinuation<Void, Never>?

    struct Unavailable: Error {}

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyHundredMeters
    }

    var authorizationDenied: Bool {
        manager.authorizationStatus == .denied || manager.authorizationStatus == .restricted
    }

    func currentLocation() async throws -> CLLocationCoordinate2D {
        if manager.authorizationStatus == .notDetermined {
            await withCheckedContinuation { (continuation: CheckedContinuation<Void, Never>) in
                authorizationContinuation = continuation
                manager.requestWhenInUseAuthorization()
            }
        }
        guard !authorizationDenied else { throw Unavailable() }
        return try await withCheckedThrowingContinuation { continuation in
            self.continuation = continuation
            manager.requestLocation()
        }
    }

    func geocode(address: String) async throws -> (CLLocationCoordinate2D, String) {
        let placemarks = try await CLGeocoder().geocodeAddressString(address, in: nil, preferredLocale: Locale(identifier: "nl_NL"))
        guard let mark = placemarks.first, let location = mark.location else { throw Unavailable() }
        let label = [mark.thoroughfare.map { "\($0) \(mark.subThoroughfare ?? "")".trimmingCharacters(in: .whitespaces) }, mark.locality].compactMap { $0 }.joined(separator: ", ")
        return (location.coordinate, label.isEmpty ? address : label)
    }

    nonisolated func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        Task { @MainActor in
            authorizationContinuation?.resume()
            authorizationContinuation = nil
        }
    }

    nonisolated func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        let coordinate = locations.last?.coordinate
        Task { @MainActor in
            if let coordinate {
                continuation?.resume(returning: coordinate)
            } else {
                continuation?.resume(throwing: Unavailable())
            }
            continuation = nil
        }
    }

    nonisolated func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        Task { @MainActor in
            continuation?.resume(throwing: error)
            continuation = nil
        }
    }
}

/// A fixed origin for UI tests and screenshots: Keizersgracht 1, Amsterdam.
final class FixtureLocationProvider: LocationProviding {
    var authorizationDenied: Bool { false }
    func currentLocation() async throws -> CLLocationCoordinate2D { FixtureStoreFinder.origin }
    func geocode(address: String) async throws -> (CLLocationCoordinate2D, String) { (FixtureStoreFinder.origin, address) }
}
