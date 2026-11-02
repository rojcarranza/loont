// Composition root: settings, catalogue, stores and lists, built once and
// handed to the screens through the environment.
import CoreLocation
import Foundation
import Observation
import SwiftData

@Observable
final class AppModel {
    let options: LaunchOptions
    let settings: Settings
    let catalogue: CatalogueManager
    let stores: StoreDirectory
    let container: ModelContainer
    let listStore: ListStore
    /// Set when the shopper taps "Done" on the Buy screen so the tab bar jumps to Insights.
    var selectedTab: Tab = .insights
    /// Bumps to reset the Groceries navigation stack after "Done".
    var groceriesResetToken = 0
    /// Insights asks the Groceries tab to open this list's verdict.
    var pendingVerdictListID: UUID?
    /// A screen asks the Groceries stack to push this route next.
    var pendingPush: GroceriesRoute?

    func push(_ route: GroceriesRoute) {
        pendingPush = route
    }

    enum Tab: Hashable { case insights, groceries, settings }

    static let supportDirectory: URL = {
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask).first ?? URL(fileURLWithPath: NSTemporaryDirectory())
        return base.appendingPathComponent("Loont", isDirectory: true)
    }()

    init(options: LaunchOptions = .fromProcess()) {
        self.options = options
        let fixtures = options.uiTestFixtures
        let directory = fixtures
            ? URL(fileURLWithPath: NSTemporaryDirectory()).appendingPathComponent("LoontFixtures-\(ProcessInfo.processInfo.processIdentifier)", isDirectory: true)
            : AppModel.supportDirectory
        try? FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)

        let defaults: UserDefaults = fixtures ? UserDefaults(suiteName: "LoontFixtures-\(ProcessInfo.processInfo.processIdentifier)") ?? .standard : .standard
        settings = Settings(defaults: defaults)
        if options.resetState {
            settings.reset()
            try? FileManager.default.removeItem(at: directory.appendingPathComponent("catalogue.sqlite"))
            try? FileManager.default.removeItem(at: directory.appendingPathComponent("stores.json"))
            for name in ["Loont.store", "Loont.store-shm", "Loont.store-wal"] {
                try? FileManager.default.removeItem(at: directory.appendingPathComponent(name))
            }
        }

        // Fixtures never download, whatever the build's settings file says.
        catalogue = CatalogueManager(directory: directory, seedURL: Bundle.main.url(forResource: "seed", withExtension: "json"), remote: fixtures ? nil : CatalogueRemote.from(.main))
        if fixtures {
            switch options.scenario {
            case .stale:
                catalogue.fetchOverrides = ["plus": Date(timeIntervalSinceNow: -3 * 24 * 60 * 60)]
            default:
                break
            }
            // Every fixture run rebuilds the catalogue so the fetch time is today.
            catalogue.removeInstalled()
            catalogue.load(installSeedIfMissing: options.scenario != .noPrices)
        } else {
            catalogue.load()
        }

        if fixtures {
            stores = StoreDirectory(finder: FixtureStoreFinder(), locations: FixtureLocationProvider(), cacheURL: directory.appendingPathComponent("stores.json"))
        } else {
            stores = StoreDirectory(finder: MapKitStoreFinder(), locations: LocationProvider(), cacheURL: directory.appendingPathComponent("stores.json"))
        }

        do {
            container = try LoontSchema.makeContainer(inMemory: fixtures, directory: directory)
        } catch {
            // A corrupt store must not keep the app from opening: fall back to memory and say so in the log.
            NSLog("Loont: could not open the list store (\(error)); using memory")
            container = (try? LoontSchema.makeContainer(inMemory: true, directory: directory)) ?? { fatalError("no model container") }()
        }
        listStore = ListStore(context: container.mainContext)

        if fixtures {
            Fixtures.install(into: self)
        }
        if options.startAtSetup {
            // A first run: nothing chosen yet, no address known.
            settings.setupComplete = false
            settings.homeAddress = ""
            settings.homeCoordinate = nil
            settings.leaveFrom = .current
        }
    }

    /// Checks the storage for a newer price file on launch and whenever the app comes to the foreground.
    func refreshCatalogue() async {
        guard catalogue.remote != nil else { return }
        await catalogue.fetchNow()
    }

    /// Looks up stores after set-up and whenever the app comes to the foreground.
    func refreshStores(force: Bool = false) async {
        guard settings.setupComplete, !catalogue.chains.isEmpty else { return }
        await stores.refresh(chains: catalogue.chains, settings: settings, force: force)
    }

    var usualChain: Chain? { catalogue.chain(settings.usualChainID) }
    var usualStoreName: String { usualChain?.name ?? settings.usualChainID.capitalized }

    func finishBuying() {
        groceriesResetToken += 1
        selectedTab = .insights
    }
}
