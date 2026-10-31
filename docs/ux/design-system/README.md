# Loont design system

Loont ("it pays off" in Dutch) is a native iOS app for iPhone and iPad that answers one question about a grocery list: **given everything I need to buy, what is the cheapest practical way to shop, and does a trip to a second store pay off?** It totals the whole basket per Dutch supermarket chain (Albert Heijn, Jumbo, Dirk, Plus, Aldi; Lidl has no price data), shows the extra distance in km, and gives one honest verdict: "Worth it. Go to Dirk." or "Not worth it. Stay with Jumbo."

The primary user is a parent doing the weekly shop, often one-handed, sometimes in the aisle with poor reception. The system is tuned for that: 18pt body text, 48–60pt tap targets, one primary action per screen, plain sentences, and a calm, warm palette.

## Sources

- GitHub: **https://github.com/rojcarranza/loont** (branch `main`)
  - `docs/PRD.md` — product requirements (v1, signed off 2026-10-30)
  - `docs/ux/DESIGN.md` — agreed screens, flow, copy and review decisions
  - `docs/ux/wireframes-v1.html` — low-fidelity wireframes with all English copy (and draft Dutch)
- Companion repo mentioned in the PRD: `rojcarranza/loont-backend` (price pipeline; not read).

The repo has no code, fonts, logo or visual design yet. The wireframes define shape and words; **everything visual here (colour, type, wordmark, app icon, components) was designed for this system.** Explore the repo docs to stay faithful to the agreed flow and copy.

## Products

One product: **Loont for iOS** (iPhone + iPad, SwiftUI, iOS 17+). Three tabs: **Insights** (home), **Groceries**, **Settings**. Weekly path: Groceries → List → Verdict → Buy → Insights. Set-up runs once. Compare per store and Item match are reached from the verdict.

---

## Content fundamentals

- **One answer, stated plainly.** Lead with the verdict, then the reason. "Worth it." / "Not worth it." both end with a full stop and get identical visual weight.
- **The no is as plain as the yes.** "Not worth it. Stay with Jumbo." Never apologetic, never salesy.
- **You and Loont.** Address the shopper as "you"; the app refers to itself by name ("Loont never takes a payment or stores a card."). No "we".
- **Sentence case** everywhere: titles, buttons, tabs. Section headers in the UI render uppercase via CSS only.
- **Euros first, always.** "You save € 4.10 compared with Jumbo, your usual store." Never a percentage without the euro amount. Compare against the usual store, never the most expensive one.
- **Number formats:** `€ 4.10` (symbol, space, two decimals), `1.9 km`, `prices 06:10`, `16 of 18 items`, `2 ×`, partial totals `€ 57.80*` with the asterisk explained.
- **Every price shows its age.** "Prices from today 06:10 · Lidl: no prices".
- **Honest edge states** say what happened and what to do: "Only 5 of 18 items are comparable. No verdict, rather than a guess."
- **Product names** stay as the chains sell them (Dutch) with an English hint: "Semi-skimmed milk 1 L · Halfvolle melk".
- **Chain names are text only.** No chain logos, trademarks or chain colours (PRD non-goal).
- **No emoji.** No exclamation marks. No hype ("Save up to 30%!").
- English only in v1; every string is externalised for a later Dutch translation (Loont het?, Inzichten, Boodschappen…).

Examples: "Is it worth it?" · "Follow this verdict" · "Next: buy in the store or online. Counts in Insights." · "Done, I bought at Dirk" · "Tick items off in the aisle; works without reception."

## Visual foundations

- **Colour.** Warm cream paper (`--cream-50` app background, white cards) with green-black ink (`--ink-900`). **Leaf green** (`--leaf-600`, `--brand`) is the single action and "pays off" colour. **Apricot** (`--apricot-500`) is the accent: the wordmark full stop, insight icon dots, saving chips (`--saving-soft` / `--saving`). Status: amber for stale prices, brick for errors/remove, sky for substitutes/info. No cool greys, no gradients. Supermarket chain colours are deliberately avoided.
- **Verdict pair.** Yes = leaf-50 fill + leaf-600 2.5px border + leaf-700 headline. No = cream-100 fill + ink 2.5px border + ink headline. Same radius, size, type and icon disc. Red is never used for "Not worth it".
- **Type.** Bricolage Grotesque 800 (optical size 96) for verdicts, money and large titles, tracking −0.02em. Figtree for everything read or tapped. Body 18/26 (one step above iOS default), callout 16, footnote 14, caption 13 minimum. Tabular figures for prices. Native builds can map Figtree → SF Pro Text if bundling is not wanted; keep Bricolage for display.
- **Spacing.** 4px base (`--space-1…9`: 4–56). Screen margin 20 (iPhone) / 32 (iPad). Sections 24 apart. Rows 60 min height, 16 horizontal padding.
- **Layout.** iOS inset-grouped lists on cream; large left-aligned titles on tab roots, inline back + centred title on pushed screens. One full-width primary button pinned at the bottom with a footnote under it. Translucent tab bar fixed at the bottom.
- **Corners.** Generous and soft: 6 tags, 10 icon tiles, 14 buttons/fields, 20 grouped cards, 28 verdict box and hero, pill for chips.
- **Cards.** White, 20 radius, `--shadow-card` (very low, warm-tinted), no borders except the verdict box. Rows inside are separated by 1px `--border-hairline`.
- **Shadows.** Three warm levels: card, raised, sheet. Most separation is by colour, not shadow.
- **Charts.** Flat HTML bars, no axes or gridlines. Verdict store = leaf, usual store = ink, others = pale leaf; partial totals hatched; no-price stores as a dashed empty track. Values are always printed as euros on the chart, and a truncated baseline is always stated ("Bars start at € 40.00"). The threshold meter marks the user's own "Worth it from" value. No price-history lines (out of scope in v1).
- **Backgrounds and imagery.** Flat cream. No photography, illustration, textures or patterns in v1. The only decorative shape is the apricot disc bleeding off the Savings hero.
- **Transparency and blur.** Only the tab bar (82% cream + 20px blur) and sheet scrim (ink 35%).
- **Motion.** Quick and calm: 120ms press, 220ms state, 360ms sheet, `--ease-standard`. Switch thumb uses a gentle spring. No bounces on content, no confetti on savings.
- **Press states.** Scale to 0.97 plus a darker fill (`--brand-pressed`) or `--surface-pressed` on rows. No hover states on iOS; the web kit mirrors press only.
- **Focus / accessibility.** `--shadow-focus` leaf ring. Contrast ≥ 4.5:1 for all text. Every icon-only control has a label. Dark mode via `[data-theme="dark"]` remaps all semantic aliases.

## Iconography

- **Set:** [Lucide](https://lucide.dev) line icons (lucide-static 0.460.0, ISC), 24 grid, 2px stroke, round caps and joins. Copied to `assets/icons/*.svg`; path data is embedded in the `Icon` component so no network is needed.
- **Substitution flag:** the native app should use **SF Symbols** (regular weight). Lucide is the closest web-available match; mapping is by name (shopping-basket ↔ basket, chart-no-axes-column ↔ chart.bar, settings ↔ gearshape, etc.).
- Icons are always line, coloured via `currentColor`; inside small tinted tiles (36px, radius 10) on list rows and Settings. Filled discs only for the verdict icon (check / house).
- Match confidence uses the **MatchDot** (full / half / empty circle), not an icon.
- No emoji. No unicode glyphs as icons except `×` in quantities and `—` for missing prices.

## Brand

- **Wordmark:** lowercase "loont" in Bricolage Grotesque 800, closed with an apricot full stop. The full stop is the idea: one plain answer. Ink on cream, white on leaf or ink. Do not recolour the dot. Built as the `Wordmark` component (type-based; there is no vector logo file yet).
- **App icon:** leaf-600 squircle, white "l" with the apricot stop (`AppIcon`).
- The name Loont is a working name pending legal review (PRD §5); Kieswinkel is the fallback.

---

## Index

- `styles.css` — entry point; imports `tokens/fonts.css`, `colors.css`, `typography.css`, `spacing.css`, `base.css`
- `assets/fonts/` — Bricolage Grotesque and Figtree (variable woff2, latin, from Google Fonts, OFL)
- `assets/icons/` — 46 Lucide SVGs
- `guidelines/` — foundation specimen cards (Colors, Type, Spacing, Brand)
- `components/` — React primitives (below), one `.card.html` per folder
- `ui_kits/ios/` — `index.html` iPhone click-through (10 screens + checklist + sheet), `ipad.html` split view; see its README
- `_dev/loader.js` — dev-only fallback that compiles component sources in the browser when `_ds_bundle.js` is not built
- `thumbnail.html`, `SKILL.md`, `github.md`

### Components

- **core:** Button, IconButton, Icon, Wordmark, AppIcon
- **display:** Pill, MatchDot, Money (+ `formatEuro`), PriceAge
- **forms:** SearchField, TextField, QuantityStepper, Switch, Segmented, CheckRow, ChoiceRow
- **lists:** GroupedSection, ListRow
- **verdict:** VerdictCard, StrategyRow, StoreRow, SavingsHero, InsightRow
- **feedback:** Notice, Sheet
- **navigation:** NavBar, TabBar
- **charts:** StoreBars, ThresholdMeter, SavingsBars, WeekStrip

No source defined a component inventory, so this set was authored from the ten agreed screens and three edge states in `docs/ux/DESIGN.md`. Every component maps to an element named there.

### UI kits

- **iOS app** — `ui_kits/ios/index.html` (iPhone), `ui_kits/ios/ipad.html` (iPad), `ui_kits/ios/flow.html` (weekly flow board, all screens with the actions between them).
