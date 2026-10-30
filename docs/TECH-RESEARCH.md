# Loont, Technical research: iPhone, iPad and a later Android app

**Owner:** Roj
**Date:** 2026-10-30
**Status:** Research, for the technical spec. Changes neither the signed-off PRD nor the design document; section 10 lists where they disagree.
**Builds on:** `Idea.md` in the second-brain vault (sections 11 to 14, 17, 19, 25, 36 to 46), `docs/PRD.md`, `docs/ux/DESIGN.md`
**Scope:** a native iOS app on iPhone and iPad now. Android is designed for here and not built.

---

## 1. Answers

| Question | Answer | Section |
|---|---|---|
| Layouts | One universal app driven by size classes, never by device type. A plain `TabView`; Groceries is a `NavigationSplitView` that collapses to a stack on iPhone. The verdict stays first on iPad too, with the per-store table one tap away. | 3 |
| iOS minimum | **iOS 18**, not the PRD's iOS 17. It strands no iPhone and three old iPad models, and it brings the SwiftData history API, Apple's place card and simpler layout code. iOS 17 would still work, with workarounds. | 4 |
| Lists and sync | Keep SwiftData with the private CloudKit database, behind a small `ListStore` seam, and gate it with a two-device test. iCloud needs the paid Apple programme, which the PRD does not plan for. | 5 |
| Catalogue | A read-only SQLite file per device, in Application Support, excluded from backup, swapped atomically. Checked on every launch, because iOS does not promise a background run. | 5 |
| Stores | MapKit works for Dutch chains when the app queries each chain by name, filters on the food market category and matches the name. Category search alone does not. A burst of about 50 searches was throttled, so results must be cached. | 6 |
| Android | **One recommendation: a language-neutral contract now (catalogue schema, manifest, golden verdict cases), with the decision logic in a pure Swift package. Android later is a plain second native app that passes the same golden cases.** No Kotlin Multiplatform and no Swift on Android now. | 7 |
| What blocks Android | Nothing has to change in v1 except six habits: keep `@Model` types, CloudKit, MapKit identifiers, SF glyphs, English reasons and Foundation formatters out of the shared parts. iCloud data can only reach Android through an export file. | 8 |
| Effort | About 4.5 to 8.5 person-weeks of the iOS plan is touched by this research. Android later is about 10 to 18 person-weeks. | 12 |

---

## 2. How to read this

- **Fact:** read in the cited source, or in Apple's SDK on this computer (Xcode 27.2, iOS 27.2 SDK, Swift 6.4.2).
- **Measured:** run by me on 2026-10-30 in a throwaway app on simulators, or against a public API. Each test ran once unless the text says otherwise. The app is not in this repository; the results are written down here.
- **Inference:** my reasoning. A recommendation is always an inference.
- `§N` means a section of `Idea.md`; `P0-N` means a PRD requirement.

### Carried over from `Idea.md`, unchanged

- The read-only catalogue stays out of the synced store (§14, §37), with `generated_at`, per-chain `fetched_at` and a stale flag after 48 hours (§37, §39).
- `PriceSource` adapters, normalisation and matching stay in the pipeline (§37, §45).
- Exhaustive search over at most 63 store sets is small enough for a device, with no solver library (§12, §37). P0-6 has since removed trip cost from it.
- SwiftData with CloudKit cannot enforce `unique`, and relationships must be optional (§14). Apple's page still says so.

### Corrected or settled by this research

| `Idea.md` said | Now | Status |
|---|---|---|
| §14: iOS 17+, "check iOS adoption before fixing this"; §44 adopted it without the check | Adoption and API checks point to iOS 18 (section 4) | Inference on facts |
| §14: SwiftData sharing is unverified | The iOS 27.2 SDK offers `.automatic`, `.none` and `.private(_:)` only, with no shared database and no `CKShare` anywhere in the SwiftData interface | Fact |
| §25: find stores by the `foodMarket` category | Too noisy alone: only 2 to 4 of 24 to 49 results were one of the six chains | Measured |
| §46, PRD question 5: a command-line MapKit test returned nothing | That failure does not carry over to an app on a simulator; per-chain search works (section 6) | Measured |
| §25: no numeric throttle limit is published | Still none published. A burst was throttled from the 51st search on a simulator (section 6) | Measured |
| §41, §44: an Apple account can wait for a device check | iCloud sync itself needs the paid programme, so sync cannot be tested without it (section 5) | Fact |
| §19 against P0-15 and DESIGN screen 7: Dirk ordering not found, yet Dirk is listed as selling online | Still unverified; dirk.nl order pages returned errors today, and only a [folder site](https://www.folderz.nl/winkels/dirk-folders.html) mentions a webshop (search snippet) | Open |

---

## 3. Layouts for iPhone and iPad

### Facts

- [`TabView`](https://developer.apple.com/documentation/swiftui/tabview) with `.sidebarAdaptable`: ["iPadOS displays a top tab bar that can adapt into a sidebar. iOS displays a bottom tab bar."](https://developer.apple.com/documentation/swiftui/tabviewstyle/sidebaradaptable) Apple's sidebar guidance says ["Consider using a tab bar first"](https://developer.apple.com/design/human-interface-guidelines/sidebars). See also [tab bars](https://developer.apple.com/design/human-interface-guidelines/tab-bars).
- [`NavigationSplitView`](https://developer.apple.com/documentation/swiftui/navigationsplitview) collapses into a stack in narrow sizes.
- [`Table`](https://developer.apple.com/documentation/swiftui/table) shows all columns in regular width, including "the inner display of iPhone Duo", and hides headers and every column after the first in compact width. Apple's advice is to make the first column richer in compact width, so one table works in both.
- [Apple's layout guidance](https://developer.apple.com/design/human-interface-guidelines/layout): "Determine layout based on size classes, not device type or orientation", and "Keep functionality the same as size classes change".
- [TN3192](https://developer.apple.com/documentation/technotes/tn3192-migrating-your-app-from-the-deprecated-uirequiresfullscreen-key): `UIRequiresFullScreen` is deprecated in iPadOS 26. On the iOS 27 SDK it no longer opts out of resizing on iPhone or iPad. A launch screen is required for App Store submission starting with iOS and iPadOS 27. So Loont cannot lock to one layout or one window size.
- [App Review 2.4.1](https://developer.apple.com/app-store/review/guidelines/): "iPhone apps should run on iPad whenever possible".
- [`ViewThatFits`](https://developer.apple.com/documentation/swiftui/viewthatfits) is available from iOS 16, `Tab` and `presentationSizing` from iOS 18 (SDK).

### Measured

I built the Insights, Groceries and Verdict screens with the wireframe copy and illustrative values, compiled for iOS 18, and ran them on iOS 27.2 simulators.

| Device | What happened |
|---|---|
| iPhone 17 | Bottom floating tab bar. Split view collapsed to a stack with a back button. The six stores showed as rows. |
| iPad Air 13-inch | Floating top tab bar, list column left, verdict right. A 4-column `Table` fits, but inside a scrolling verdict at fixed height it scrolled by itself and hid the Lidl row. |
| iPad Air 13-inch, `.sidebarAdaptable` | Same, plus a sidebar toggle in the tab bar. With three flat tabs it adds nothing, and opening it would stack a second sidebar beside the list column. |
| iPad mini | Same split view, but `ViewThatFits` fell back to rows because the detail column was too narrow for the table. No device check was involved. |
| iPhone Duo (the one display I could capture, 1398 x 2034 pixels) | The app reported compact width and 382 x 644 points. The tab bar became a vertical rail on the trailing edge, the status bar moved into it, and the split view collapsed. The simulator refused to capture the other display, so Apple's "regular on the inner display" is read, not measured. |
| iPad Air 13-inch, Insights | An adaptive grid gave three columns of uneven height and a large empty area below. |

### Recommendation (inference)

- **One universal target.** Branch on `horizontalSizeClass` and available width, never on `UIDevice` or a screen size. The iPhone Duo rail and the resizable iPad window both make device checks wrong.
- **Plain `TabView` with three `Tab`s.** Do not use `.sidebarAdaptable`: three flat tabs have nothing for a sidebar to add.
- **The Groceries tab holds the only split view.** Insights and Settings have no second column.
- **Do not put `Table` inside a scrolling parent.** Compare per store is its own view.
- **Keep DESIGN §6:** "Verdict first, the per-store table one tap away." iPad has room to show both, and it must not. My test screen did, only to test the table.

```
iPhone (compact width)                iPad (regular width)
+--------------------+                +---------------------------------------+
|  < Weekly groceries|                |      [Insights][Groceries][Settings]  |
|  Worth it.         |                +-------------+-------------------------+
|  Go to Dirk.       |                | + New list  |  Worth it.              |
|  You save € 4.10   |                | > Weekly    |  Go to Dirk.            |
|  [Compare] [Follow]|                |   Monthly   |  You save € 4.10        |
+--------------------+                |   Last week |  [Compare]    [Follow]  |
| Insights Groc Sett |                +-------------+-------------------------+
+--------------------+
```

### Screen by screen (inference)

| Screen | iPhone (compact) | iPad (regular) | SwiftUI |
|---|---|---|---|
| 1 Set-up | Full-screen form | Same form, centred at form width | `Form` in `.fullScreenCover`, or a sheet with `.presentationSizing(.form)` |
| 2 Insights | One column of cards | Two columns at most: "Saved this month" across the top, cards in equal rows, capped width | `ScrollView`, `Grid` or `LazyVGrid`, not an unbounded adaptive grid |
| 3 Groceries | Full list, tap pushes | List column; the chosen list opens beside it | `NavigationSplitView` sidebar |
| 4 List | Pushed | Detail column; search, rows, and the summary with "Is it worth it?" pinned at the bottom | `.searchable`, `List`, `.safeAreaInset(edge: .bottom)` |
| 5 Verdict, worth it | Pushed over the list | Pushed in the detail column, content at readable width; the list column stays | `NavigationStack` inside the detail |
| 6 Verdict, not worth it | As 5 | As 5 | Same view, same weight for the no (DESIGN §2) |
| 7 Buy | Two boxes stacked | "In the store" and "Online" side by side when wide enough; one box for Aldi and Lidl | `ViewThatFits` over `HStack` and `VStack`. Checklist pushed; it works offline |
| 8 Compare per store | Rows | All columns, sortable | One `Table` whose first column carries the detail in compact width |
| 9 Item match | Sheet | Sheet at form width | `.sheet`; the same shape as an Android bottom sheet later |
| 10 Settings | `Form` | `Form` at readable width | `NavigationStack`, no split view |
| No prices yet, Prices out of date, Too few to compare | Card in the screen | Same card, same width as its neighbours | One shared state card view, as DESIGN §5 specifies |

The wireframes draw phones only, at 330 px, so nobody has reviewed these iPad layouts yet. The design system has to cover regular width. Release also needs a launch screen and iPad screenshots.

---

## 4. iOS minimum: iOS 18

### Facts

- **Adoption, Apple:** on June 7, 2026, iOS 26 ran on [79% of all iPhones and 86% of those from the last four years; iPadOS 26 ran on 68% of all iPads and 79% of the last four years](https://developer.apple.com/support/app-store/).
- **Adoption, [TelemetryDeck](https://telemetrydeck.com/survey/apple/iOS/majorSystemVersions/), end of September 2026:** iOS 26 at 74.58%, iOS 27 at 16.27%, iOS 18 at 7.09%. Its panel includes iPads. Inference: the panel leans to indie apps in the US and EU, and about 2% remains on iOS 17 or older.
- **Hardware from 17 to 18:** [iPhone XR, XS and XS Max are on the iOS 17 list](https://support.apple.com/guide/iphone/models-compatible-with-ios-17-iphe3fa5df43/17.0/ios/17.0) and [still on the iOS 18 list](https://support.apple.com/guide/iphone/models-compatible-with-ios-18-iphe3fa5df43/18.0/ios/18.0), so no iPhone is lost. [iPadOS 17](https://support.apple.com/guide/ipad/ipad-models-compatible-with-ipados-17-ipad213a25b2/17.0/ipados/17.0) against [iPadOS 18](https://support.apple.com/guide/ipad/ipad-models-compatible-with-ipados-18-ipad213a25b2/18.0/ipados/18.0) loses iPad (6th generation), iPad Pro 10.5-inch and iPad Pro 12.9-inch (2nd generation).
- **Store rules:** [since April 28, 2026 apps must build with Xcode 26 and the iOS 26 SDK; since September 9, 2026 they must target iOS 13 or later](https://developer.apple.com/news/upcoming-requirements/). EU distribution needs a stated trader status under the Digital Services Act.
- **API availability, read from the SDK:**

| API | From | Why Loont needs it |
|---|---|---|
| SwiftData `fetchHistory`, `#Index` | iOS 18 | History shows what changed after a sync, which is where duplicates get found (section 5) |
| `MKMapItemDetailViewController` | iOS 18 | Apple's place card, the only public route to opening hours I found |
| `MKMapItem.identifier` | iOS 18 | Re-finds a cached store, where a result carries one |
| `Tab`, `presentationSizing` | iOS 18 | Simpler layout code (section 3) |
| `MKMapItem.location`, `init(location:address:)` | iOS 26 | Replaces `placemark`, deprecated at 26 |

### Recommendation (inference)

- **iOS 18.** The cost is three old iPad models and about 2% of devices. PRD §4 starts with Roj's own household, so today it costs nothing. The gain is the list above.
- **The case is modest. iOS 17 still works:** a full scan for duplicates instead of history, the older tab syntax, no place card. `regionPriority` is not a reason, because the default search proved better (section 6). §14 also carries an unverified iOS 17.0 to 17.3 sync bug from a single blog.
- **Not iOS 26:** Apple's June figure left 21% of all iPhones on something older, and Loont needs no iOS 26 feature. The one cost is a small `#available` wrapper around `placemark`. Compiling the test app for iOS 18 rejected `MKMapItem.location` (measured).
- **Not tested:** only iOS 27.x simulators are installed here, so iOS 18 behaviour was compiled, never run.

---

## 5. On-device storage and iCloud sync

### Where each kind of data lives

| Data | Where | Syncs | Reason (inference) |
|---|---|---|---|
| Lists and items | SwiftData, private CloudKit | Yes | P0-1, §14 |
| Followed verdicts | SwiftData, append-only records | Yes | The tally is a sum of records, never a counter, so two devices cannot overwrite each other |
| List price snapshots | SwiftData, small records per list and date | Yes | P0-14 needs "over recent weeks" and the catalogue has no history |
| Threshold, usual store, store limit | SwiftData settings record | Yes | The verdict should match on both devices |
| Catalogue | Read-only SQLite, Application Support | No, per device | P0-3, §14. Re-downloadable, and the same on all devices |
| Store cache and km | Local cache | No | Depends on where the device is |
| Current location | Memory only | No | DESIGN screen 1 copy |
| Home address | Local on the device | No | Keeps "your location stays on your device" literally true. Set once per device |

### Facts on sync

- [Apple on SwiftData sync](https://developer.apple.com/documentation/swiftdata/syncing-model-data-across-a-persons-devices): it uses `NSPersistentCloudKitContainer` underneath; needs Background Modes remote notifications; `unique` is unsupported; relationships must be optional; no deny rule; "CloudKit schemas are additive only" after promotion to production. It also states "The iCloud capability requires an active Apple Developer account with admin permissions".
- [Apple's capability table](https://developer.apple.com/help/account/reference/supported-capabilities-ios): iCloud CloudKit and push notifications need the paid programme. Maps and background modes also work on a free account. The [programme costs 99 USD per membership year](https://developer.apple.com/programs/enroll/), which Apple says may vary by region.
- **SDK:** SwiftData has no shared database and no `CKShare`. iOS 27 adds `ResultsObserver`, `SectionedResults` and history tokens, nothing on sharing. So P2 household sharing is out of reach for SwiftData today. Apple's sharing path is [Core Data](https://developer.apple.com/documentation/coredata/sharing-core-data-objects-between-icloud-users), or [`CKSyncEngine`](https://developer.apple.com/documentation/cloudkit/cksyncengine-5sie5) (iOS 17) with your own store.
- **Third party:** [SQLiteData](https://github.com/pointfreeco/sqlite-data) 1.12.1 (iOS 16+) is built on [GRDB](https://github.com/groue/GRDB.swift) v7.11.1 and offers CloudKit sync and sharing. Its authors [argue the case against SwiftData](https://pointfree.co/blog/posts/175-upcoming-live-stream-a-vision-for-modern-persistence) and are not neutral.
- **Reports, anecdotal, none reproduced:**
  - [One developer says sync stopped completely after the iOS 26 update](https://developer.apple.com/forums/thread/811675), with no code changed. The reply asks for logs, and I read no resolution.
  - [One developer reports duplicates after each app update](https://developer.apple.com/forums/thread/772007). An answer there says duplicates can appear when several app instances upload the same data, and that you remove them "with your own algorithm and code".
  - [Another developer asks how to merge duplicates before they reach the screen](https://developer.apple.com/forums/thread/745329), since Core Data has a mechanism for this.

### Recommendation (inference)

- **Keep the PRD's choice of SwiftData with private CloudKit.** Android does not decide this: no option here reaches CloudKit from Android natively, so a cross-platform reason to leave it does not exist.
- **Put it behind a `ListStore` seam.** Views and the decision package see plain Swift structs and never an `@Model` type. That keeps the fallback open and the logic portable.
- **Gate it, once the paid account exists, with a two-device test:** create on both offline, edit the same list on both, delete, sign out of iCloud, no iCloud account, and iCloud storage full. If it fails or cannot be explained, move to SQLiteData or GRDB with `CKSyncEngine`. That path also opens P2 sharing.
- **Rules that make sync survivable:** stable UUIDs set in code; dedupe from history; every attribute optional or defaulted; every synced record carries `catalogue_version` where a price is involved; review the schema before promoting it, because production is additive only.
- **Encrypted fields:** `.allowsCloudEncryption` exists if a later version syncs the home address.

### Catalogue on the device

- **Facts:** [Caches can be purged; use `isExcludedFromBackup` for data that can be downloaded again](https://developer.apple.com/documentation/foundation/optimizing-your-app-s-data-for-icloud-backup). [The system decides when `BGAppRefreshTask` runs](https://developer.apple.com/documentation/backgroundtasks/choosing-background-strategies-for-your-app). System SQLite is 3.54.0 with FTS4 and FTS5 present (measured on the iOS 27.2 simulator).
- **Recommendation:**
  - Keep it in Application Support with `isExcludedFromBackup`. Download to a temporary file, verify size and hash, swap atomically, keep the previous file until the swap succeeds.
  - Check the manifest on every launch; that is the guarantee. Background refresh and background `URLSession` are extras that sometimes save a wait. P0-3 "downloads it in the background" cannot be promised as written.
  - Read through GRDB, opened read-only. The pipeline runs on Linux, where [GRDB says support comes from contributors and is not officially maintained](https://github.com/groue/GRDB.swift), so do not assume it there; LOB-5 should pick its SQLite writer deliberately.
  - Size: §17 read about 10 MB of JSON for Checkjebon. The real file size and the cost of a daily download on mobile data are unmeasured until LOB-5 produces a catalogue.

---

## 6. Stores near me: MapKit on Dutch names

This settles PRD question 5.

**Measured** on an iOS 27.2 simulator: five cities, one search per chain in a 6 km box with `regionPriority = .required`, compared with OpenStreetMap chain tags within 3 km. Each cell gives the food market results within 3 km whose name matches the chain, then OpenStreetMap.

| City | Albert Heijn | Aldi | Dirk | Jumbo | Lidl | Plus |
|---|---|---|---|---|---|---|
| Amsterdam | 22 + 2 to go / 50 (hit the cap of about 24, nearest 1.7 km only) | 3 / 3 | 6 / 6 | 10 / 8 | 5 / 5 | 0 / 0 |
| Utrecht | 17 + 4 to go / 19 | 2 / 2 | 1 / 1 | 7 / 6 | 3 / 3 | 4 / 4 |
| Rotterdam | 24 / 26 (hit the cap, 2.4 km) | 3 / 3 | 7 / 7 | 7 / 5 | 5 / 5 | 1 / 1 |
| Zwolle | 7 + 3 to go / 5 | 3 / 3 | 0 / 0 | 7 / 7 | 2 / 2 | 1 / 1 |
| Eindhoven | 13 + 2 to go / 11 | 3 / 3 | 0 / 0 | 4 / 5 | 5 / 5 | 1 / 1 |

The rule, and why each part is needed:

1. **Query per chain, not per category.** A category-only `.foodMarket` search gave 24 to 49 results, of which only 2 to 4 were one of the six chains; the rest included Gall & Gall, Nespresso and tea shops. The word "supermarkt" capped at about 25 results and matched a coffeeshop called De Supermarkt.
2. **Leave `regionPriority` at its default, and sort by distance.** A second run compared both settings on 25 city and chain pairs, and the default won:
   - Food market results within 3 km were equal in 22 pairs. The other three were all Albert Heijn: 17 against 21 in Utrecht, 7 against 10 in Zwolle, 12 against 15 in Eindhoven. Each gap equals the number of "to go" and XL stores in the first run. This run did not log names, so that match is inference.
   - With the default, 593 of 594 results were food markets with the chain's name. With `.required`, 179 of 187 were.
   - The default also shows a chain that is not nearby. Amsterdam has no Plus within 3 km: `.required` returned six results, none a supermarket, and the default returned 21 PLUS stores up to 23.6 km away. A Zwolle search for Dirk reached 79.8 km, so distance must decide what counts as near.
3. **Keep only `MKPOICategoryFoodMarket`.** Without it, "Plus" returned Nirva Pharma Plus, Plus Size and A Plus Repair, and "Dirk" returned Dirk Kremers and Zanggroep Dirk under `.required`. The default rarely needs this, but it costs one line.
4. **Match the name against aliases per chain:** `PLUS`, `Albert Heijn`, `Albert Heijn XL`, and `AH to go` as a separate decision. Inference: leave "to go" out, because its range and prices differ from a full store and the catalogue has no such prices.
5. **Keep the nearest three to five** (P0-5). The cap of about 24 per search costs nothing at that length.
6. **Cache, and back off.** One refresh is six searches. The second run made 60 in one burst: the first 50 worked, and all 10 after that failed with `MKError.loadingThrottled` (code 3). The first run's 40 searches and 12 ETA requests were not throttled. Normal use stays well under this, but the limit is real, and I did not measure how long it lasts. Keep the back-off from §25.

Further results:

- 42 to 46 of 45 to 49 category results carried an identifier in the large cities, and 22 of 24 in Zwolle, so identifiers help caching but cannot be required.
- 12 `calculateETA` calls in a row took 0.06 to 0.12 seconds each.
- **Opening hours:** the public MapKit headers have no opening hours property. That is a conflict with screen 7 (section 10).
- **OpenStreetMap ([Overpass](https://overpass-api.de/), one request):** 3,127 Dutch supermarkets carry the six brands: Albert Heijn 979, Jumbo 676, ALDI 468, Lidl 438, PLUS 435, Dirk 131. 2,516 of them (about 80%) carry `opening_hours`. I did not compare these with official store totals.

---

## 7. Keeping Android from being a rewrite

### What Android would actually need (inference)

- **Matching and normalisation are already shared.** They run in the pipeline, and every client reads the result from the catalogue (PRD §8).
- **The decision logic is small.** Prices, a threshold, a store limit, at most 63 store sets (P0-6, §12): probably a few hundred lines. LOB-4 will show the real size.
- **Most of the app is screens and platform services.** Sharing logic would save little, so sharing should cost little.

### The four options

| | A. Shared schema and golden cases, then a second native app | B. Kotlin Multiplatform | C. Swift on Android | D. Plain second native app, no contract |
|---|---|---|---|---|
| **What is shared** | Catalogue schema, manifest, golden verdict cases. Swift logic for backend and iOS; Kotlin port checked by the cases | Logic compiled from Kotlin for both | The Swift logic itself. With Skip Fuse, also SwiftUI screens | Nothing but the catalogue file |
| **Cost on iOS now** | About 1 week; the backend needs most of it anyway | Kotlin and Gradle in the iOS build; Swift pipeline decision (§44) reversed or two languages kept | None beyond A | None |
| **Cost when Android starts** | Decision logic port, about 1 week | None for logic | JNI bridge and toolchain, or Skip | Port plus finding the differences by hand |
| **Maturity (facts)** | Ordinary tooling | [Google: "officially supported... for sharing business logic", "stable and production-ready"](https://developer.android.com/kotlin/multiplatform). [Swift export is "currently in Alpha and still incomplete, so breaking changes are expected"](https://kotlinlang.org/docs/native-swift-export.html). The build uses [a Gradle task in an Xcode run script](https://kotlinlang.org/docs/multiplatform/multiplatform-direct-integration.html) | [First official SDK in Swift 6.3](https://www.swift.org/blog/swift-6.3-released/). [Needs the open-source toolchain and Android NDK r30](https://www.swift.org/documentation/articles/swift-sdk-for-android-getting-started.html). [swift-java 0.7.0: "no guarantee of API stability until... 1.0"](https://github.com/swiftlang/swift-java). [Skip](https://skip.dev/docs/faq/) is free and open source; [its Fuse mode adds about 60 MB to the Android bundle](https://skip.dev/docs/modes/) | Ordinary tooling |
| **If Android never comes** | Tests and a clean package remain useful | A permanent cost for nothing | No cost, if only re-checked later | No cost |
| **Main risk** | Golden cases miss a case and the two apps drift | The iOS build depends on another toolchain from now on | Young bridge, app size | Two apps give different verdicts and nobody can tell |

Compose Multiplatform and Flutter fail the "native" requirement and were not compared further.

### Recommendation (inference): option A

**Do this now, in phase 2:**

1. Own the contract in `loont-backend/contract/`: the catalogue schema, the manifest schema, and golden verdict cases as JSON.
2. Write the decision logic as a pure Swift package, `LoontDecision`, with no Apple-only imports, built and tested on Linux in CI. The pipeline uses it for the measured premise (P0-13), and the app uses it for the verdict.
3. Run the golden cases in that package's tests.

**Do this when Android starts:**

1. Build a plain Kotlin and Compose app.
2. Port the decision logic and make it pass the same golden cases. That one rule is what keeps the verdict the same on both.
3. Take a day first to re-check Swift on Android. Because `LoontDecision` is pure Swift, calling it through a bridge is an option that costs nothing today. If the bridge has matured it saves the one-week port; if not, the recommendation stands unchanged.

**Why not B:** it costs every iOS build from now on, to save about one week of porting at a date nobody has set.
**Why not C now:** it can be chosen later at no extra cost, and the tools are still young.
**Why not D:** the product promises one honest answer per list (PRD §2), and D has no way to check that two apps give the same one.

```
            loont-backend/contract/             (language neutral)
     catalogue schema | manifest | golden verdict cases
              |                    |                 |
              v                    v                 v
  pipeline (Swift, Linux)   LoontDecision (Swift)   Android later (Kotlin)
              |              |            |              passes the same
              |              v            v              golden cases
              |        premise report   iOS app
              v
     catalogue.sqlite + manifest  ----> read by every app
```

### What the contract says

**Manifest.** PRD §8 fields, plus what clients need:

```json
{
  "schema_version": 3,
  "min_reader_schema": 2,
  "catalogue_version": "2026-10-30.1",
  "generated_at": "2026-10-30T05:10:00Z",
  "licensed": false,
  "size_bytes": 8400000,
  "sha256": "...",
  "chains": { "dirk": { "fetched_at": "2026-10-30T04:40:00Z" } }
}
```

`min_reader_schema` lets the pipeline add columns without breaking older apps. An app that is too old keeps its last catalogue and shows "Prices out of date".

**Catalogue rules:**

- Money in integer cents; dates in UTC; identifiers in ASCII (`dirk`, not "Dirk").
- A nullable `product_url` per chain product, for P0-15.
- A chain-neutral product group id, so a list item refers to a group rather than one chain's row.
- Plain columns only as the contract, with a normalised `search_text`. A search index is each platform's own business. Android's framework SQLite [varies by API level, from 3.18 at API 26 to 3.50 at API 37](https://developer.android.com/reference/android/database/sqlite/package-summary), and community sources report no FTS5 there ([CommonsWare](https://commonsware.com/Room/pages/chap-roomfts-001), [an app's issue tracker](https://github.com/TWiStErRob/net.twisterrob.inventory/issues/356)). I read no official statement. A portable reader can use the [bundled driver](https://developer.android.com/kotlin/multiplatform/sqlite), which compiles SQLite from source for each platform.
- Store identity is provider-neutral: `chain, lat, lon, name, provider, provider_id`.

**Golden case.** The expected result is written as codes. Real cases take their prices from a development snapshot; the values below only show the shape:

```json
{
  "id": "not-worth-it-under-threshold",
  "input": {
    "usual_chain": "jumbo",
    "threshold_cents": 300,
    "max_stores": 2,
    "stores": [ { "chain": "jumbo", "distance_m": 1100 }, { "chain": "dirk", "distance_m": 4500 } ],
    "items": [ { "group": "milk-semi-1l", "quantity": 2, "prices_cents": { "jumbo": 119, "dirk": 105 } } ]
  },
  "expected": {
    "verdict": "stay",
    "chain": "jumbo",
    "saving_cents": 28,
    "reasons": [ "saving_under_threshold" ]
  }
}
```

**Rules for the logic:**

- Reasons are codes, never English sentences, so each app words them in its own strings.
- Ties break on a fixed order, written in the contract.
- No Foundation formatters inside the package: formatting belongs to each app.
- Each edge state gets a case: partial totals, a stale chain, a missing chain, too few comparable items, brand lock.
- Because development prices cannot be published (PRD §5), the golden cases stay private until a licence says otherwise.

**List file.** A small versioned JSON file for one list, with group ids, names and quantities. Screen 4's Share button can already send it. It is also the only exit from iCloud to Android (section 8).

---

## 8. Apple-only choices and what they block

| Choice | Blocks Android? | Do now | Android later |
|---|---|---|---|
| SwiftData `@Model` types | Only if they leak | Keep them behind `ListStore`; share plain structs | Room or SQLite |
| CloudKit private database | **Yes, for the data.** No Android SDK. [CloudKit JS](https://developer.apple.com/documentation/cloudkitjs) can reach the private database, and an embedded web view is allowed, but it means an Apple sign-in inside an Android app and a [web services reference last updated in 2016](https://developer.apple.com/library/archive/documentation/DataManagement/Conceptual/CloudKitWebServicesReference/index.html) | Add the list file. Do not build on CloudKit JS | Drive app data folder, below. Move between platforms by list file |
| `NSUbiquitousKeyValueStore` | Same as CloudKit | Do not use it; settings go through `ListStore` | Same as above |
| `MKMapItem` identifiers | Yes, if stored in the contract | Use provider-neutral store identity | Provider's own id |
| MapKit search | Replaced, not blocked | Keep the rule in section 6 behind a `StoreFinder` seam | Google Places, or an OpenStreetMap store table (below) |
| MapKit ETA | No | The logic takes `distance_m` as an input | Straight-line distance, or a paid routing API |
| `BGTaskScheduler`, background `URLSession` | No | The manifest is plain HTTP | [WorkManager](https://developer.android.com/develop/background-work/background-tasks/persistent/getting-started/define-work) |
| SF Pro and SF Symbols | **Yes, for a shared visual identity.** [The font licence covers Apple platforms' apps and mock-ups only](https://developer.apple.com/fonts/). I read [forum reports on symbols](https://developer.apple.com/forums/thread/757407), not the symbols licence itself | Design system names icons by role and states the type scale in its own tokens, so an Android set can map onto them | Material Symbols or a set of our own |
| iOS system visual style | No | Do not make the Loont identity depend on it | Material styling |
| String Catalogs | No | Plain placeholders, no Apple-only pluralisation tricks in shared words | A small script to `strings.xml` |
| VisionKit, WidgetKit, App Intents (P1) | No | Stay out of shared code | Equivalents exist; not researched |
| English reasons, Foundation formatters in logic | Yes, quietly | Codes and integers in `LoontDecision` | Own strings |

### Android sync and stores (facts, for later)

- **Sync:** the [Drive app data folder](https://developers.google.com/workspace/drive/api/guides/appdata) is hidden and only the app can reach it, under the [`drive.appdata` scope](https://developers.google.com/workspace/drive/api/guides/api-specific-auth), described as non-sensitive. It is deleted when the user removes the app from Drive, and it cannot be shared. [Auto Backup](https://developer.android.com/identity/data/autobackup) is 25 MB per app with at least 24 hours between backups, on idle and Wi-Fi: backup and restore, not live sync.
- **Places:** [Google Nearby Search Pro is 5,000 free per month, then 32 USD per 1,000](https://developers.google.com/maps/billing-and-pricing/pricing). [Its terms bar pre-fetching and most caching](https://cloud.google.com/maps-platform/terms), with [`place_id` as the allowed exception](https://cloud.google.com/maps-platform/terms/maps-service-terms).
- **OpenStreetMap:** free, but [ODbL](https://www.openstreetmap.org/copyright) attaches attribution and share-alike duties to a derived store table.

### Inference

- **Same user, iPhone and Android, live:** this needs a Loont account or server, which breaks "no account, no server-side user data" (P0-11). Do not plan it. A person who moves platform exports a list file.
- **Android only, between own devices:** the Drive folder is the honest match for "your own iCloud". A Google consent prompt is not a Loont account, but it is one more screen than iOS has.
- **Android stores:** an OpenStreetMap store table built by the pipeline fits "no paid services" and also supplies opening hours, subject to the lawyer's view on share-alike. Google Places costs money at scale and cannot be cached.

---

## 9. What to add to the open tasks (inference)

- **LOB-4 (decision engine):** owns `contract/` and `LoontDecision`.
- **LOB-5 (pipeline):** adds the manifest fields, `product_url`, `search_text`, and picks its Linux SQLite writer.
- **LOON-4 (iOS app):** universal target, `ListStore` and `StoreFinder` seams, the section 6 rule, the catalogue rules, iOS 18 if the PRD changes.

---

## 10. Conflicts with the signed-off documents

Neither document was edited. These need a decision from Roj.

| # | Document says | Finding | Suggested resolution |
|---|---|---|---|
| 1 | PRD §5: iOS 17 minimum | iOS 18 fits better (section 4) | Change to iOS 18 |
| 2 | PRD §5: "native iOS"; wireframes draw phones only; no document mentions iPad or Android | Now iPhone and iPad, with Android to follow | Add iPad to the platform line and to design system scope; add Android as a future item |
| 3 | DESIGN screens 1 and 2, §2, wireframes: "stays on your iPhone", "computed on the iPhone", "Lists live on the iPhone" | Wrong on iPad | Say "your device" |
| 4 | DESIGN screen 1: "Your location stays on your iPhone"; P0-5 saved home address; PRD private CloudKit | Syncing the home address through iCloud would contradict the sentence | Keep the home address on the device |
| 5 | PRD §5: "No paid services", "No Apple Developer account yet; simulator until a device check matters"; phase 4 gate is the simulator | P0-1 and P0-11 need CloudKit, which needs the [99 USD per year programme](https://developer.apple.com/programs/enroll/). Phase 4 can pass with sync untested | Budget the programme, and add the two-device test to the phase 4 gate |
| 6 | PRD §8: "App owns the decision"; question 7: the shared part "shrinks to the catalogue schema" | P0-13 and phase 2 measure verdicts in `loont-backend`, so the backend needs the logic too (§40 against §45) | Shared `LoontDecision` package, which also answers question 7 |
| 7 | P0-14 and DESIGN screen 2: cheapest "over recent weeks"; non-goal "Price history" | The catalogue has one day of prices, so the app must keep its own small snapshots | Allow on-device list snapshots; the non-goal still covers a price history feature |
| 8 | DESIGN screen 7: opening hours in the store box | No opening hours in public MapKit. `MKMapItemDetailViewController` is Apple's place card; I did not check what it shows for these stores. OpenStreetMap covers about 80% | v1: hours through Apple's place card or Maps; OpenStreetMap only after the lawyer's view |
| 9 | P0-15 and screen 7: "Open dirk.nl with my list"; "16 of 18 items available online" | I found no documented way to hand a list to any chain's shop. Dirk has no affiliate programme (§46), and its online ordering is unverified (§19). Online availability is not a field of any source read | v1: open the shop, with per-item links where the catalogue has them, and copy the list. Verify Dirk. Treat "online" as "present in that chain's online feed" |
| 10 | P0-3: "downloads it in the background" | iOS does not guarantee it | Check on launch; background is a bonus |
| 11 | DESIGN screen 4: "Share"; non-goal "Household sharing" | Undefined what Share sends | Share sends the list as a file or text through the system share sheet, with no `CKShare` |

P0-5 holds, using the per-chain rule in section 6. PRD question 5 can close.

---

## 11. Risks

| Risk | Odds | Impact | Handling |
|---|---|---|---|
| SwiftData sync fails or cannot be diagnosed; reports of iOS 26 breakage are anecdotal | Medium | High | `ListStore` seam, two-device gate, SQLiteData fallback |
| Sync goes untested because the paid programme is not planned | High | High | Conflict 5 |
| CloudKit schema mistake after production promotion, as it is additive only | Low until release | High | Review before promoting |
| Duplicate records after sync inflate the tally | Medium | Medium | UUIDs, history dedupe, tally summed from unique records |
| MapKit data changes, misses stores or throttles; tested in five cities, in two runs on a simulator | Medium | Medium | Cache and back off; manual override and straight-line fallback already in P0-5; re-test on a device |
| iPad layouts unreviewed, and a change to the agreed design | Medium | Low | Design system covers regular width and gets a review |
| iOS 18 behaviour never run here | Medium | Low | Install an iOS 18 simulator before the first real build |
| Daily catalogue too big for mobile data | Unknown | Medium | Measure in LOB-5; compress; skip a download while the current file is fresh |
| Swift and Kotlin logic drift | Low with cases | High | Golden cases required in both, added with every bug fix |
| OpenStreetMap share-alike reaches into the catalogue | Unknown | Medium | Lawyer question before any store table ships |
| The data licence blocks public release | High | High | Unchanged: track L in PRD §11, and independent of platform |

---

## 12. Rough effort (inference)

For one developer, in person-weeks, ±50%. Nothing here was measured, and the first LOB-4 commit will test these numbers.

**iOS, touched by this research:**

| Work | Weeks | Task |
|---|---|---|
| Contract folder with first 10 to 20 golden cases | 0.5 to 1 | LOB-4 |
| `LoontDecision` pure package on Linux CI | 1 to 2 | LOB-4 |
| Universal layouts beyond an iPhone-only app, on four sizes | 1 to 2 | LOON-4 |
| `ListStore`, SwiftData, two-device gate | 0.5 to 1 | LOON-4 |
| Catalogue download, swap, stale states | 0.5 to 1 | LOON-4 |
| Store search rule, cache, override | 0.5 to 1 | LOON-4 |
| List file behind Share | 0.5 | LOON-4 |
| **Total** | **about 4.5 to 8.5** | Most of it exists in the plan already; the iPad layouts and the contract are the additions |
| If the sync gate fails: SQLiteData or `CKSyncEngine` | add 1 to 2 | LOON-4 |

**Android, later:**

| Work | Weeks |
|---|---|
| Compose app: ten screens, three edge states, phones and tablets | 6 to 10 |
| Decision port passing the golden cases | 1 |
| Catalogue reader | 0.5 |
| Store source | 1 to 3 |
| Drive sync | 1 to 2 |
| Play Store readiness | 0.5 to 1 |
| **Total** | **about 10 to 18** |

Sharing logic through Kotlin Multiplatform would save about the 1 week in that table, which is the numeric case for option A.

---

## 13. Not verified

- SwiftData sync itself: no paid account exists, so nothing was tested across devices.
- iOS 18 behaviour: compiled for it, ran only on iOS 27.2.
- iPhone Duo's second display: the simulator would not capture it. The layout there is Apple's statement only.
- MapKit on a real device or over several days: five cities and two runs on a simulator. The throttle appeared once, at 50 searches in a burst; its time window and any limit per device are unknown. The second run's last five Eindhoven chains failed, so the comparison in section 6 covers 25 pairs, not 30.
- What `MKMapItemDetailViewController` shows for Dutch supermarkets.
- Dirk's online ordering, and any chain's way to accept a list from another app.
- FTS5 on Android: community sources only.
- An actual Swift build for Android: I did not run it, to avoid about 2 GB of downloads the recommendation does not depend on.
- SF Symbols licence text: forum reports only.
- Android equivalents for VisionKit, WidgetKit and App Intents, and the catalogue's real size.
