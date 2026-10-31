# Loont iOS UI kit

Hi-fi recreation of the ten screens agreed in `docs/ux/DESIGN.md` / `docs/ux/wireframes-v1.html` (rojcarranza/loont), built from the design-system components. Copy is taken verbatim from the wireframes.

- `index.html` — iPhone (402×874 frame). Tap through, or use the "Jump to a screen" list. State persists in localStorage (`loont-kit`).
- `ipad.html` — iPad landscape split view: sidebar · lists + items · verdict.

Screens: `SetupScreen` (1), `InsightsScreen` (2), `GroceriesScreen` (3), `ListScreen` (4, with quantity sheet), `VerdictScreen` (5 yes / 6 no, with the stale edge state), `BuyScreen` (7, with offline checklist), `CompareScreen` (8), `ItemScreen` (9), `SettingsScreen` (10). Shared shell in `Screen.jsx`, sample data in `data.jsx`, routing in `App.jsx`.

Interactions: set-up choices; open lists; edit quantities; brand-lock switch; "Worth it from" stepper in Settings flips the weekly verdict when above € 4; "Done, I bought at Dirk" adds € 4.10 to Insights.

- `flow.html` — canvas board of the weekly path (Set-up → Groceries → List → Verdict → Buy → Insights) with the tap that moves you between screens, plus side screens (Not worth it, Compare, Item, Settings).

Charts: Insights has saved-per-verdict bars and a 4-week cheapest-store strip; Verdict has a threshold meter; Compare per store uses store bars.
