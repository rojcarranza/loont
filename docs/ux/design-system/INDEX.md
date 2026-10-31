# Loont design system: index

The design team's Loont design system and iPhone/iPad mock, copied unchanged from `Loont Design System.zip` (199 files). The iOS build follows it. Read `README.md` in this folder first: it holds the content rules, colour, type, spacing, iconography and brand rules.

Source of truth for screens and copy: `docs/ux/DESIGN.md` and `docs/ux/wireframes-v1.html`. Source of truth for requirements: `docs/PRD.md`. Where the system and those documents differ, the differences are listed in the task report, not resolved here.

## What is here

| Path | What it is | How the iOS build uses it |
|---|---|---|
| `README.md` | Product summary, content, colour, type, spacing, icon and brand rules | Read first; the rules every screen follows |
| `tokens/*.css` | Colour, type, spacing, radius, shadow and motion values (light and `[data-theme="dark"]`) | Source for the values in the SwiftUI theme: copy the numbers, not the CSS |
| `styles.css`, `tokens/fonts.css` | Entry stylesheet and font-face rules | Reference only; fonts come from `assets/fonts/` |
| `assets/fonts/` | Bricolage Grotesque (display) and Figtree (text), variable woff2, OFL | Bundle in the app for display type; Figtree may map to SF Pro Text (README) |
| `assets/icons/` | 46 Lucide line icons (SVG) | Reference for icon meaning; the native app uses SF Symbols (README, icon section) |
| `components/` | React primitives with `.d.ts` contracts and `.prompt.md` usage notes; `*.card.html` previews | Spec for each SwiftUI view: names, props, states and copy. Do not port the JSX |
| `ui_kits/ios/` | Clickable iPhone (`index.html`), iPad (`ipad.html`) and flow board (`flow.html`) with ten screens | The visual reference for every screen; `README.md` there maps screens to the wireframes |
| `guidelines/` | Specimen cards for colour, type, spacing, voice, wordmark and app icon | Visual check while building |
| `_ds_bundle.js`, `_ds_manifest.json`, `_dev/loader.js` | Built bundle, component manifest and dev-only browser loader | Not used by the iOS build |
| `_adherence.oxlintrc.json` | Lint config for the web kit | Not used by the iOS build |
| `SKILL.md`, `github.md`, `thumbnail.html`, `.thumbnail` | Skill entry, sync note from the design team, app thumbnail | Reference only |

## How the iOS build should use it

1. Build SwiftUI theme constants from `tokens/colors.css`, `tokens/typography.css`, `tokens/spacing.css`. Include the dark values.
2. Follow each screen in `ui_kits/ios/` against its wireframe in `docs/ux/wireframes-v1.html`. Copy comes from the wireframes.
3. Layout on iPhone uses 20 pt margins; iPad uses 32 pt (`--screen-margin-ipad`).
4. The kit is a web prototype. It is a visual reference, not code to port. Components in `components/` describe the SwiftUI views to write.
5. Keep English strings in a String Catalog so Dutch can follow later (PRD requirement).
6. Chain names are text only; no chain logos or colours.

Files here are a copy of the design team's zip and were not edited. Changes go back through the design team, then a new copy.
