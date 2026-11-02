# Loont, Product Requirements Document (PRD)

**App name:** Loont ("it pays off")
**Owner:** Roj
**Date:** 2026-10-30
**Status:** v1 signed off by Roj on 2026-10-30; wireframes agreed the same day (see `Design - Loont`)
**Repositories:** `git@github.com:rojcarranza/loont` (iOS app), `git@github.com:rojcarranza/loont-backend.git` (price pipeline)
**Companion docs:** `Idea.md` in the second-brain vault (market and technical research, sections 1 to 52), `docs/ux/DESIGN.md` (agreed wireframes) and `Technical Spec - Loont`

---

## 1. Problem statement

Dutch grocery shoppers who want to pay less have to check several supermarket sites, cannot total a whole basket per chain, and cannot tell whether a second store is worth the extra trip. Existing apps (Spaartje, Mandje, Btrkoop, troli, GIGAgoedkoopste) answer "where is each product cheapest" and sell a savings percentage. None found models the cost of the trip or says "stay where you are".

Loont answers one question: **given everything I need to buy, what is the cheapest practical way to shop, and does a split pay off?** It compares the whole basket per store, shows the extra distance and time of every option, and gives an honest "not worth it" when the saving is under the threshold the user set.

---

## 2. Goals

- **One honest answer per list:** a recommendation with its reason, and "stay at X, a split saves only EUR Y" when that is the truth.
- **Show the saving, and insights:** every recommendation shows the euro saving against the user's usual store; an Insights home screen keeps the monthly tally of followed recommendations and says what the price data shows about the user's own lists.
- **From verdict to purchase:** after a verdict the user goes on to buy, in the store with directions and a checklist, or online at the chain's own shop with the list handed over; Loont never takes a payment.
- **Fresh, visible prices:** prices refresh automatically every day; every price shows its age; a stale chain is shown as stale, never as current.
- **Trust in matches:** like-for-like products with a visible confidence, a brand lock, and no silent substitutes.
- **Private and free:** no account, no ads, no data sale; lists live on the device and sync through the user's own iCloud.
- **English only in v1, translations later:** the interface is written in English; Dutch and other languages come later as translations of externalised strings (Roj's choice at the wireframe review, 2026-10-30; the Dutch copy drafted in the wireframes is kept for that); product names stay as the chains sell them (Dutch) with an English hint where it helps; euro unit prices; essentials first.

---

## 3. Non-goals (v1)

- Receipt scanning and user-contributed prices (settled: no manual price entry).
- Delivery-fee and slot comparison ("order online instead").
- Household sharing of lists between accounts.
- Price history, "buy now or wait" alerts.
- The Philippines market.
- Lidl folder offers; Lidl appears as "no price data".
- The licensed price adapter itself, until a licence exists.
- App Store or public TestFlight release while the data is unlicensed.
- Chain logos or trademarks in the app.
- Accounts, analytics beyond Apple's, ads.

---

## 4. Target users

- **Roj's household first:** the app runs on the owner's own devices with development data until a licence exists.
- **A Dutch shopper by car or bike** with one to three supermarkets within reach who buys mostly essentials and wants to know which store to use this week.
- **The "which store should I use" asker:** someone who will act on a clear yes or no, not study a price table.

---

## 5. Constraints and assumptions

- **Price data is the gating risk.** Jumbo and Dirk forbid scraping by contract; AH and Plus bar republishing beyond personal use; Apple guideline 5.2.2 requires permission to show third-party content. Target: a licensed feed (Supermarktscanner first). Checkjebon JSON is development-only and never ships publicly (Idea sections 16, 32 to 34).
- **Six chains:** Albert Heijn, Jumbo, Dirk, Plus, Aldi (partial online assortment), Lidl (no online prices, a data gap).
- **Platform:** native iOS, Swift 6, SwiftUI, iOS 17 minimum. English is the development language; every user-facing string goes through String Catalogs so Dutch and later languages are translations. Lists in SwiftData with the private CloudKit database (uniqueness enforced in code, relationships optional). The price catalogue is read-only and stays out of the synced store.
- **Backend:** a Swift command-line pipeline in `loont-backend`, scheduled daily on GitHub Actions (Linux), publishing a versioned catalogue file to Cloudflare storage behind a small Worker that checks a key; development builds hold the read key (`loont-backend/docs/TECH-SPEC.md` sections 5 and 6). The storage is Workers KV, which needs no payment method; R2 was planned but asks for one. Near-zero running cost.
- **Money:** free, no revenue plan yet. No paid services in v1.
- **Accounts:** none. No Apple Developer account yet; simulator until a device check matters.
- **Delivery:** direct merges to `main` in both Loont repositories are allowed (owner's instruction, 2026-10-30); the vault stays the documentation home.
- **Name:** Loont stays the working and repository name (Roj's decision, 2026-10-30). A registered Benelux word mark LOONT (BOIP 1190864, 2009, classes 35, 41, 44, Zubaja B.V.) exists; class 35 covers price comparison services. The lawyer answers whether the public App Store name can be Loont before any release; Kieswinkel is the fallback. No App Store app is named Loont; `loont.app` is free, `loont.nl` is not.

---

## 6. User stories

### Shopper
- As a shopper I build a list by searching products, set quantities, and reuse last week's list, so a new week takes a minute.
- As a shopper I set my usual store and leave from my current location or my home address, so recommendations are about stores I can actually reach.
- As a shopper I ask "what should I do with this list" and get one recommendation with its reason, so I do not read a price table.
- As a shopper I see "you save EUR 4.10 against Jumbo" on each recommendation and "saved this month: EUR 23" for the ones I followed, so I know the app is worth it.
- As a shopper I get "stay at Jumbo, a split saves only EUR 1.20" when that is true, so I trust the yes when it comes.
- As a shopper I lock a brand ("only this brand of coffee") and see match confidence, so a wrong match never costs me.
- As a shopper I use the list in the aisle offline, with the last downloaded prices and their age, so weak reception in the store does not matter.
- As a shopper I change the minimum saving worth a trip and the maximum number of stores, so the answer matches my life.
- As a shopper, after a verdict I go on to buy: in the store with a tick-off checklist and directions, or online at the chain's own shop with my list handed over, so the saving turns into a purchase.
- As a shopper I open the app on an Insights screen that shows what I saved and what the prices say about my lists (which store was cheapest for my weekly shop lately, how my usual store compares on my regulars), so the app is useful between shops too.

### Edge, empty and error states
- A chain with no data (Lidl) shows "no price data" and never wins a recommendation.
- A chain older than 48 hours shows as stale with its date, and the recommendation says which chains it could not use.
- An item with no confident match at a chain shows "not comparable" and is excluded from that chain's total, with the total marked partial.
- No catalogue downloaded yet: the list works, comparison says "no prices yet, connect once".
- No supermarket found nearby: the user picks chains and distances by hand.
- Too few comparable items: "not enough prices to compare" instead of a guess.

---

## 7. Requirements

### Must-have (P0), the app is not viable without these
1. **Lists:** search the catalogue, add with quantity, edit, reuse previous lists, sync across the user's own devices.
2. **Matching:** normalised products (brand, type, size, unit, price per 100 g, litre or piece), match tiers (exact EAN, brand plus size, house-brand substitute, category generic), a visible confidence, a brand lock, never a silent substitute, never an invented price.
3. **Daily catalogue:** a versioned catalogue built by the pipeline every day, with `generated_at` and per-chain `fetched_at`; the app downloads it in the background and shows the price age; a chain older than 48 hours is stale.
4. **Swappable price source:** one `PriceSource` interface in the pipeline; swapping the source touches one adapter and the source selection; a non-licensed catalogue cannot be published to a public channel (a test proves both).
5. **Stores near me:** the current location (auto-detected, on request) or a saved home address; nearest three to five candidate stores from MapKit; distance per store in km, cached, with a manual override and a straight-line fallback. No work location and no travel mode (removed on the owner's feedback, 2026-10-30).
6. **Verdict model:** groceries after promotions per store and per allowed combination, compared with the usual store, judged against the user's threshold (default EUR 3) and the maximum stores per trip (default 2); the extra distance of every option is shown in km, never converted to euros from an outside figure; no travel mode, trip cost or time value in v1 (removed on the owner's feedback, 2026-10-30, to keep the product on grocery saving; the threshold stands in for what a trip costs the user); exhaustive search over store combinations on device.
7. **Three strategies:** cheapest single store, cheapest combination, best within the store limit after extra costs; one recommendation with its reason.
8. **Shown saving:** the euro saving against the usual store (never the most expensive store); "no saving to be had today" when staying put wins; a monthly and all-time tally counting only recommendations the user marked as done on the Buy screen; no percentage without the euro amount.
9. **Honest answers:** "stay at X" when the split does not clear the threshold; "not enough prices" when data is thin.
10. **Offline:** the list and last catalogue usable without a connection.
11. **Privacy:** no account, no server-side user data, private CloudKit only, no analytics beyond Apple's.
12. **Languages:** English only in v1; every user-facing string goes through String Catalogs so Dutch and further languages are a translation job, not a code change; the Settings language row shows English and says Dutch is coming.
13. **Measured premise:** on real development data, about 200 staples give matched coverage per chain, the share of "stay at one store" answers, and the median saving of the best split, written to the backend docs before the app is built.
14. **Insights home:** the home screen shows the saving this month, the latest verdict, the followed verdicts, the price age, and insights computed on the device from the catalogue and the user's own lists (which store was cheapest for a list over recent weeks, how the usual store compares on the user's regulars, notable price gaps on items in the lists); no data beyond the catalogue and the device.
15. **Buy at the chosen store:** after a verdict, a Buy screen with the store's address, directions through Maps, and an offline tick-off checklist; where the chain sells groceries online (AH, Jumbo, Plus, Dirk; not Aldi or Lidl) a hand-off that opens the chain's own shop with the list, using product links where the catalogue has them; items the chain does not sell online are named; "Done" counts the saving in Insights; Loont never takes a payment or stores a card.

### Nice-to-have (P1), strong fast-follows
- Promotions and card pricing (regular, promo, X+Y gratis, X voor Y, member-only, validity dates, "with card" and "without card" totals). Needs a source with promo fields; Checkjebon has none.
- Add items by barcode (VisionKit) and from the share sheet; widgets; Siri and Shortcuts.
- Unit-price view per item across chains.
- Delivery as a comparison option (fees and minimum orders per chain).
- Filling the chain's online basket directly, where a chain offers an API or affiliate deep links (track L).
- Travel mode, trip cost per km and a value of time in the verdict (removed from v1 on the owner's feedback, 2026-10-30).
- Dutch interface as the first translation (English only in v1, owner's choice, 2026-10-30).

### Future (P2), design for, do not build
- Household sharing (CKShare; decides SwiftData versus Core Data plus CKSyncEngine).
- Price history and alerts.
- Lidl folder offers once their terms are read.
- Receipts as an optional extra for personal history only.
- The Philippines market.

---

## 8. Price source model (settled)

- **Backend owns the data:** `loont-backend` holds `PriceCore` (the `PriceSource` protocol, adapters, normalisation, matching) and the pipeline that writes the catalogue. Adapters: `CheckjebonSource` (development, `licensed = false`), later `LicensedSource`.
- **Catalogue is the contract:** a versioned SQLite file plus manifest (`schema_version`, `generated_at`, per-chain `fetched_at`, `licensed`). The app depends only on this schema, never on a source.
- **App owns the decision:** the app makes every decision on the phone. The optimizer and the net-cost model are the `LoontDecision` library in `loont-backend`, which the app takes by version tag (TECH-SPEC in `loont-backend`, round 1 question 3); `loont` holds MapKit, lists and UI, and reads the catalogue read-only.
- **Publish guard:** the pipeline refuses to publish an unlicensed catalogue to the public channel; development catalogues go to a private channel or are bundled in local builds only.
- **Lidl:** absent from every catalogue until a licensed source covers it.
- **Online hand-off:** the Buy screen opens the chain's own shop; product links come from the affiliate programmes found in research (AH on Partnerize, Jumbo on TradeTracker, Plus and Lidl on Awin) once Loont is accepted as a publisher, which also makes the hand-off a possible, honest revenue line. Track L.

---

## 9. Success metrics

### Leading (days to weeks)
- Matched coverage of the 200 staples at least 80% for AH, Jumbo, Dirk and Plus on development data (proposed target; measure first, then fix).
- Catalogue refresh succeeds on at least 95% of days; a failed day marks chains stale, never silently repeats old prices.
- A recommendation for a 30-item list computes in under one second on an iPhone from 2021 or later.
- Zero cases of a stale or expired price shown as current (tolerance zero).
- The "stay at one store" share and median split saving are measured and written down, whatever they are.

### Lagging (weeks to months)
- Roj's household uses Loont for its weekly shop four weeks in a row.
- The monthly tally of followed recommendations is positive and believable to the user.
- A licensed feed is signed, or the lawyer's opinion clears a fallback, before any public release.

---

## 10. Open questions

1. **Licence:** what Supermarktscanner offers (chains, Aldi and Lidl, promotions, EANs, price). New lead: AH (Partnerize, since 2024), Jumbo.com (TradeTracker, since 2018) and Lidl NL (Awin, since Oct 2026) run affiliate programmes; a publisher account would show whether their product feeds carry grocery prices under written terms. Dirk and Aldi have none. Owner: Roj, track L.
2. **Lawyer:** one-hour Dutch IP opinion on Databankenwet, contract terms, unfair competition and Apple 5.2.2 for the fallback options. Owner: Roj.
3. **Name:** decided 2026-10-30: keep Loont as the working and repository name; the lawyer answers whether the public app name can be Loont before any release; Kieswinkel is the fallback. Registering `loont.app` (free) is Roj's call meanwhile.
4. **Closed:** Aldi has no site terms of use (only in-store house rules); the AH terms PDF adds nothing beyond art. 14 and the app reverse-engineering clause. **Still open:** the AH Bonus non-member price (P1, needs promotion data anyway).
5. **MapKit** matching of Dutch chain names: a command-line test returned nothing; test inside the app on the simulator.
6. **Premise:** does a split ever beat the best single store by more than the trip cost? Answered by P0 item 13 before the app is built; if rarely, Loont is a "which store this week" advisor and the marketing changes.
7. **Backend language:** Swift was chosen for shared code with the app; with two repositories the shared part shrinks to the catalogue schema. Swift stays the recommendation (one language, one toolchain), to be confirmed at the technical spec.
8. **Apple Developer account** timing, for the first device check.

---

## 11. Phasing

| Phase | Outcome | Gate |
|---|---|---|
| 0. PRD | This document signed off | Roj's sign-off |
| 1. UX mocks | Done 2026-10-30: ten screens mocked in Lavish, agreed with Roj after three rounds, written to `Design - Loont` | Design sign-off (done) |
| 2. Decision engine | `loont-backend`: `PriceCore`, Checkjebon development adapter, matching, measured premise report | Tests on real snapshots; report committed |
| 3. Daily pipeline | Scheduled catalogue with staleness and the publish guard | Two real runs; guard tested |
| 4. iOS app v1 | `loont`: Insights home, groceries lists, three strategies, verdict, Buy screen with store checklist and online hand-off, offline | Full journey on the simulator |
| L. Licence and lawyer | Runs beside every phase from day one | Blocks public release only |
