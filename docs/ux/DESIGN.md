# Loont, Design document (wireframes v1)

**App name:** Loont (working name; public name after the lawyer's view, see Idea.md section 47 in the second-brain vault)
**Owner:** Roj
**Date:** 2026-10-30
**Status:** Agreed by Roj in Lavish on 2026-10-30 after three review rounds; every screen marked Keep
**Source:** `docs/ux/wireframes-v1.html` in the `loont` repository (open it in a browser; a toggle shows the Dutch copy beside the English)
**Companion docs:** `docs/PRD.md` (requirements), `Idea.md` in the second-brain vault (research and decision log, sections 48 to 51)
**Next:** Roj builds the design system with Claude from the PRD and this document in `loont`

---

## 1. What this document is

- The agreed shape and words of every screen, before colours, type or icons exist.
- The decisions Roj made during the review, so the design system and the app do not reopen them.
- Not a visual design. Layout, colour, type, icons, motion and component styling belong to the design system.

---

## 2. Principles the screens follow

- **One verdict per list.** The app exists for screen 5: one sentence, the saving in euros, the reason. The table is one tap away, never first.
- **The no is as plain as the yes.** "Not worth it. Stay with Jumbo." gets the same weight as "Worth it."
- **Every price shows its age.** "prices 06:10" sits on every verdict; a stale chain is marked, a missing chain says why.
- **Nothing from outside the app decides the verdict.** The user's threshold and store limit are the only inputs besides prices and distance. No car cost per km, no travel mode, no time value in v1.
- **A saving counts only when the user says Done.** Insights never guesses.
- **English only in v1.** Strings are externalised; Dutch is a later translation. Product names stay as the chains sell them (Dutch), with an English hint where it helps.
- **No account, no payment.** Lists live on the iPhone and in the user's own iCloud. Buying happens at the store or in the chain's own shop.

---

## 3. Navigation and flow

Three tabs: **Insights** (home), **Groceries**, **Settings**.

Weekly path: Groceries (3) → List (4) → Verdict (5 or 6) → Buy (7) → Insights (2). Set-up (1) runs once. Compare per store (8) and Item match (9) are reached from the verdict. Settings (10) sits beside the path.

Dutch names for later: Inzichten, Boodschappen, Lijst, Loont het?, Kopen, Instellingen, Vergelijk per winkel.

---

## 4. Screens

### 1. Set-up (once)
- **Purpose:** two questions, then in. No account, no e-mail.
- **Elements:** "Where do you usually shop?" (chain list, one chosen); "Where do you leave from?" with "Use my current location" (auto-detected, default) or a home address; privacy line "Your location stays on your iPhone; it is only used to find stores near you"; Done; footer "No account needed. Lists stay on your iPhone and in your own iCloud."
- **Removed on review:** Work as a starting point; the travel-mode question (bike, car, walk, transit).

### 2. Insights (home)
- **Purpose:** see that the app pays off, and what the price data says about your own lists.
- **Elements:** "Saved this month" with the euro amount, "N verdicts followed, compared with Jumbo, your usual store"; "What your lists say" with insight lines (which store was cheapest for a list over recent weeks, how the usual store compares on the user's regulars, a notable price gap on an item in a list); "Latest verdict" row with the verdict pill; "All followed verdicts, since September € X" row (the old Saved history); price age line "Prices from today 06:10, Lidl: no prices"; tab bar.
- **Rule:** everything is computed on the iPhone from the catalogue and the user's lists. Nothing else is collected.

### 3. Groceries (your lists)
- **Purpose:** where the user sets a list of groceries. One list per shopping trip.
- **Elements:** "+ New list"; rows with the list name, item count, date and last verdict pill ("Worth it: Dirk", "Not worth it", "Reuse" for an older list); hint "Tap a list to edit it, then ask Is it worth it?"; tab bar.
- **Example lists:** Weekly groceries, Monthly stock-up, Last week. (The Birthday example was dropped on review as confusing.)

### 4. List
- **Purpose:** build the list: search, quantity, match dot per item, brand lock.
- **Elements:** back to the list name; Share; search box "Search a product, e.g. semi-skimmed milk"; item rows with a match dot (full = exact match everywhere, half = substitute somewhere, empty = not comparable), name, size, quantity pill, "brand locked" pill where set; summary "18 items, 16 comparable, 1 substitute, 1 not"; primary button "Is it worth it?".

### 5. Verdict: Worth it
- **Purpose:** the screen the app exists for.
- **Elements:** "prices 06:10" in the bar; a bordered verdict box: "Worth it." then "Go to Dirk (street)." then "You save € 4.10 compared with Jumbo, your usual store. 1.9 km from you."; "Why:" line (how many items are cheaper, which are not comparable, how much further the store is in km); the three strategies as rows: everything at the recommended store, everything at the usual store, the best split with "+ km"; a line on why the split is or is not recommended against the threshold, and missing chains; links "Compare per store" and "Settings"; primary button "Follow this verdict" with "Next: buy in the store or online. Counts in Insights."

### 6. Verdict: Not worth it
- **Elements:** same frame; "Not worth it." then "Stay with Jumbo." then "The cheapest other store (Dirk) is € 1.20 less, under your € 3 threshold, and 3.4 km further."; "No saving worth a trip today. Change your threshold in Settings."; the same three rows; link "Compare per store"; secondary button "Buy at Jumbo" with "Does not count as a saving in Insights."

### 7. Buy at the chosen store
- **Purpose:** turn the verdict into a purchase. Added on review.
- **Elements:** header "Buy at Dirk"; summary line with the list, item count and the saving; **In the store** box: store name and address, distance, opening hours, "Open in Maps", "Start checklist" (tick items off in the aisle, works without reception); **Online** box: the chain's domain, "16 of 18 items available online, delivery or pick-up", "Open dirk.nl with my list", a note naming the items the chain does not sell online; line "Loont never takes a payment or stores a card."; primary button "Done, I bought at Dirk" with "Counts € 4.10 in Insights".
- **Online availability by chain:** AH, Jumbo, Plus and Dirk sell groceries online; Aldi and Lidl do not, so only the store option shows for them.
- **Rule:** the hand-off opens the chain's own shop with the list; product links come from the affiliate programmes (Idea section 46) once Loont is accepted as a publisher. Filling a chain's basket directly needs the chain's permission and is a later feature.

### 8. Compare per store
- **Elements:** rows per chain with matched count ("17 of 18"), distance in km, total; the recommended chain marked "verdict", the usual store marked "usual"; partial totals marked with an asterisk and explained; a chain without prices shows "no prices available" and no total; price age per chain; "Per item" and "Full totals only" controls.

### 9. Item: the match per store
- **Elements:** item name and size; "This brand only (Calvé)" switch; rows per chain with the matched product name, match tier ("exact", "substitute", "not found"), price and unit price; a substitute is labelled and, when the brand lock is on, shown as excluded; confidence line ("high, same barcode") and price age; "Choose another product" and "Remove".

### 10. Settings
- **Elements:** **Stores:** usual store; where you leave from (current location or home); home address; stores near you (count found). **When a trip is worth it:** "Worth it from" (default € 3.00); "Max stores per trip" (default 2). **App:** Language (English; Dutch later); Loyalty cards (later, greyed); About prices and sources; tab bar.
- **Removed on review:** Work; "Usually by" (travel mode); "Car cost per km"; "My time is worth".

---

## 5. Edge states (cards inside a screen, not separate screens)

- **No prices yet:** "Your list works. For a verdict Loont needs to fetch prices once: connect to the internet." with "Fetch now".
- **Prices out of date:** "Plus is from 3 days ago and is left out. Verdict based on 4 stores." with a "stale" badge.
- **Too few to compare:** "Only 5 of 18 items are comparable. No verdict, rather than a guess. See which items are missing." with "Per item".

---

## 6. Decisions made in the review

| Question | Decision (2026-10-30) |
|---|---|
| Language | English only in v1; Dutch later as a translation. The Dutch copy drafted in the wireframes is kept for that. |
| Buying online | Open the chain's own shop with the list; product links through the affiliate programmes. In-store checklist always. |
| Verdict layout | Verdict first, the per-store table one tap away. |
| Navigation | Three tabs: Insights (home), Groceries, Settings. |
| Counting a saving | Counts when the user taps Done on the Buy screen. |
| Trip cost | No car cost per km, travel mode or time value in v1; the user's threshold stands in for what a trip costs them. |
| Starting point | Current location, auto-detected, or a home address. No work location. |
| Examples | Lists are one shopping trip each; the Birthday example became Monthly stock-up. |

All ten screens and the three edge states were marked Keep in round 3.

---

## 7. Left to the design system

- Colour, type, spacing, icons, the verdict box treatment, the match dots, the tab bar, motion.
- The phone frames in the wireframes are 330 px wide, 13 px body text; the design system sets the real sizes.
- Chain names appear as text only; no chain logos or trademarks (PRD non-goal).
- Dark mode, Dynamic Type and VoiceOver labels for every control.

---

## 8. What the review changed, round by round

1. **Round 1:** English beside every Dutch label; English first; language as a feature.
2. **Round 2:** Birthday example replaced; car cost per km removed; the threshold stands in for the trip.
3. **Round 3:** Lists home became Insights; Groceries got its own screen; Buy screen added; work location and travel mode removed; distances in km.
4. **Close:** agreed; English only in v1.
