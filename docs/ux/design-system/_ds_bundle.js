/* @ds-bundle: {"format":4,"namespace":"LoontDesignSystem_9ff2fe","components":[{"name":"SavingsBars","sourcePath":"components/charts/SavingsBars.jsx"},{"name":"StoreBars","sourcePath":"components/charts/StoreBars.jsx"},{"name":"ThresholdMeter","sourcePath":"components/charts/ThresholdMeter.jsx"},{"name":"WeekStrip","sourcePath":"components/charts/WeekStrip.jsx"},{"name":"AppIcon","sourcePath":"components/core/AppIcon.jsx"},{"name":"Button","sourcePath":"components/core/Button.jsx"},{"name":"ICON_NAMES","sourcePath":"components/core/Icon.jsx"},{"name":"Icon","sourcePath":"components/core/Icon.jsx"},{"name":"IconButton","sourcePath":"components/core/IconButton.jsx"},{"name":"Wordmark","sourcePath":"components/core/Wordmark.jsx"},{"name":"MatchDot","sourcePath":"components/display/MatchDot.jsx"},{"name":"Money","sourcePath":"components/display/Money.jsx"},{"name":"Pill","sourcePath":"components/display/Pill.jsx"},{"name":"PriceAge","sourcePath":"components/display/PriceAge.jsx"},{"name":"Notice","sourcePath":"components/feedback/Notice.jsx"},{"name":"Sheet","sourcePath":"components/feedback/Sheet.jsx"},{"name":"CheckRow","sourcePath":"components/forms/CheckRow.jsx"},{"name":"ChoiceRow","sourcePath":"components/forms/ChoiceRow.jsx"},{"name":"QuantityStepper","sourcePath":"components/forms/QuantityStepper.jsx"},{"name":"SearchField","sourcePath":"components/forms/SearchField.jsx"},{"name":"Segmented","sourcePath":"components/forms/Segmented.jsx"},{"name":"Switch","sourcePath":"components/forms/Switch.jsx"},{"name":"TextField","sourcePath":"components/forms/TextField.jsx"},{"name":"GroupedSection","sourcePath":"components/lists/GroupedSection.jsx"},{"name":"ListRow","sourcePath":"components/lists/ListRow.jsx"},{"name":"NavBar","sourcePath":"components/navigation/NavBar.jsx"},{"name":"TabBar","sourcePath":"components/navigation/TabBar.jsx"},{"name":"InsightRow","sourcePath":"components/verdict/InsightRow.jsx"},{"name":"SavingsHero","sourcePath":"components/verdict/SavingsHero.jsx"},{"name":"StoreRow","sourcePath":"components/verdict/StoreRow.jsx"},{"name":"StrategyRow","sourcePath":"components/verdict/StrategyRow.jsx"},{"name":"VerdictCard","sourcePath":"components/verdict/VerdictCard.jsx"}],"sourceHashes":{"components/charts/SavingsBars.jsx":"4d23b89a66dd","components/charts/StoreBars.jsx":"3bfe5c0824d2","components/charts/ThresholdMeter.jsx":"8b2d8ac74e63","components/charts/WeekStrip.jsx":"d1bff4049e5a","components/core/AppIcon.jsx":"bd1d385ecab1","components/core/Button.jsx":"37eb7f7890fc","components/core/Icon.jsx":"a439027fd690","components/core/IconButton.jsx":"cbe05d112bc8","components/core/Wordmark.jsx":"e65dd38f9b43","components/display/MatchDot.jsx":"fd343b204227","components/display/Money.jsx":"db121c4cf51e","components/display/Pill.jsx":"b7be547be98b","components/display/PriceAge.jsx":"74f61a5488ce","components/feedback/Notice.jsx":"9712f3e6eb53","components/feedback/Sheet.jsx":"422117c3e2f2","components/forms/CheckRow.jsx":"970dcee69026","components/forms/ChoiceRow.jsx":"d612b7cef14b","components/forms/QuantityStepper.jsx":"5240e0ca34ca","components/forms/SearchField.jsx":"10979833d2fb","components/forms/Segmented.jsx":"ce5228abec62","components/forms/Switch.jsx":"d7a12471dda6","components/forms/TextField.jsx":"ac3ac82eb1f2","components/lists/GroupedSection.jsx":"939c64dffa73","components/lists/ListRow.jsx":"dd2f91c78aca","components/navigation/NavBar.jsx":"579f2c804ad6","components/navigation/TabBar.jsx":"eb191f5daeca","components/verdict/InsightRow.jsx":"4e327b9fd35f","components/verdict/SavingsHero.jsx":"de9b00cbe1aa","components/verdict/StoreRow.jsx":"c4c31808ef36","components/verdict/StrategyRow.jsx":"81dbd49c590c","components/verdict/VerdictCard.jsx":"50bb24d7cd4e","ui_kits/ios/App.jsx":"96865c73843a","ui_kits/ios/BuyScreen.jsx":"f8cba626e43b","ui_kits/ios/CompareScreen.jsx":"5372fd812d04","ui_kits/ios/GroceriesScreen.jsx":"47a546a1d940","ui_kits/ios/InsightsScreen.jsx":"ba2e263dda10","ui_kits/ios/ItemScreen.jsx":"07e773d580b1","ui_kits/ios/ListScreen.jsx":"23c72fe707d4","ui_kits/ios/Screen.jsx":"969ce60d4947","ui_kits/ios/SettingsScreen.jsx":"b3bcb047a5a4","ui_kits/ios/SetupScreen.jsx":"a4a278b96b03","ui_kits/ios/VerdictScreen.jsx":"d500ef5fe669","ui_kits/ios/data.jsx":"4130e85c1f6d","ui_kits/ios/ios-frame.jsx":"24642b887be3"},"inlinedExternals":[],"unexposedExports":[{"name":"formatEuro","sourcePath":"components/display/Money.jsx"}]} */

(() => {

const __ds_ns = (window.LoontDesignSystem_9ff2fe = window.LoontDesignSystem_9ff2fe || {});

const __ds_scope = {};

(__ds_ns.__errors = __ds_ns.__errors || []);

// components/core/AppIcon.jsx
try { (() => {
// App icon: leaf green squircle with a lowercase "l" and the apricot full stop.
function AppIcon({
  size = 64,
  style
}) {
  return /*#__PURE__*/React.createElement("span", {
    role: "img",
    "aria-label": "Loont app icon",
    style: Object.assign({
      width: size,
      height: size,
      borderRadius: size * 0.225,
      background: 'var(--leaf-600)',
      display: 'inline-flex',
      alignItems: 'center',
      justifyContent: 'center',
      boxShadow: 'inset 0 -' + size * 0.04 + 'px 0 rgba(0,0,0,.12)'
    }, style)
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      display: 'inline-flex',
      alignItems: 'baseline',
      font: '800 ' + size * 0.7 + 'px/1 var(--font-display)',
      color: '#FFFFFF',
      letterSpacing: '-0.04em',
      marginTop: -size * 0.06,
      fontVariationSettings: '"opsz" 96'
    }
  }, "l", /*#__PURE__*/React.createElement("span", {
    style: {
      display: 'inline-block',
      width: size * 0.15,
      height: size * 0.15,
      borderRadius: '50%',
      background: 'var(--apricot-500)',
      marginLeft: size * 0.04
    }
  })));
}
Object.assign(__ds_scope, { AppIcon });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/core/AppIcon.jsx", error: String((e && e.message) || e) }); }

// components/core/Icon.jsx
try { (() => {
// Path data copied verbatim from Lucide (lucide-static@0.460.0, ISC licence). See assets/icons/ for the SVG files.
const ICONS = {
  "arrow-right": "<path d=\"M5 12h14\"></path><path d=\"m12 5 7 7-7 7\"></path>",
  "badge-check": "<path d=\"M3.85 8.62a4 4 0 0 1 4.78-4.77 4 4 0 0 1 6.74 0 4 4 0 0 1 4.78 4.78 4 4 0 0 1 0 6.74 4 4 0 0 1-4.77 4.78 4 4 0 0 1-6.75 0 4 4 0 0 1-4.78-4.77 4 4 0 0 1 0-6.76Z\"></path><path d=\"m9 12 2 2 4-4\"></path>",
  "calendar": "<path d=\"M8 2v4\"></path><path d=\"M16 2v4\"></path><rect width=\"18\" height=\"18\" x=\"3\" y=\"4\" rx=\"2\"></rect><path d=\"M3 10h18\"></path>",
  "chart-no-axes-column": "<line x1=\"18\" x2=\"18\" y1=\"20\" y2=\"10\"></line><line x1=\"12\" x2=\"12\" y1=\"20\" y2=\"4\"></line><line x1=\"6\" x2=\"6\" y1=\"20\" y2=\"14\"></line>",
  "check": "<path d=\"M20 6 9 17l-5-5\"></path>",
  "chevron-down": "<path d=\"m6 9 6 6 6-6\"></path>",
  "chevron-left": "<path d=\"m15 18-6-6 6-6\"></path>",
  "chevron-right": "<path d=\"m9 18 6-6-6-6\"></path>",
  "circle-check": "<circle cx=\"12\" cy=\"12\" r=\"10\"></circle><path d=\"m9 12 2 2 4-4\"></path>",
  "circle-help": "<circle cx=\"12\" cy=\"12\" r=\"10\"></circle><path d=\"M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3\"></path><path d=\"M12 17h.01\"></path>",
  "circle-slash": "<circle cx=\"12\" cy=\"12\" r=\"10\"></circle><line x1=\"9\" x2=\"15\" y1=\"15\" y2=\"9\"></line>",
  "clock": "<circle cx=\"12\" cy=\"12\" r=\"10\"></circle><polyline points=\"12 6 12 12 16 14\"></polyline>",
  "copy": "<rect width=\"14\" height=\"14\" x=\"8\" y=\"8\" rx=\"2\" ry=\"2\"></rect><path d=\"M4 16c-1.1 0-2-.9-2-2V4c0-1.1.9-2 2-2h10c1.1 0 2 .9 2 2\"></path>",
  "credit-card": "<rect width=\"20\" height=\"14\" x=\"2\" y=\"5\" rx=\"2\"></rect><line x1=\"2\" x2=\"22\" y1=\"10\" y2=\"10\"></line>",
  "ellipsis": "<circle cx=\"12\" cy=\"12\" r=\"1\"></circle><circle cx=\"19\" cy=\"12\" r=\"1\"></circle><circle cx=\"5\" cy=\"12\" r=\"1\"></circle>",
  "euro": "<path d=\"M4 10h12\"></path><path d=\"M4 14h9\"></path><path d=\"M19 6a7.7 7.7 0 0 0-5.2-2A7.9 7.9 0 0 0 6 12c0 4.4 3.5 8 7.8 8 2 0 3.8-.8 5.2-2\"></path>",
  "external-link": "<path d=\"M15 3h6v6\"></path><path d=\"M10 14 21 3\"></path><path d=\"M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6\"></path>",
  "globe": "<circle cx=\"12\" cy=\"12\" r=\"10\"></circle><path d=\"M12 2a14.5 14.5 0 0 0 0 20 14.5 14.5 0 0 0 0-20\"></path><path d=\"M2 12h20\"></path>",
  "house": "<path d=\"M15 21v-8a1 1 0 0 0-1-1h-4a1 1 0 0 0-1 1v8\"></path><path d=\"M3 10a2 2 0 0 1 .709-1.528l7-5.999a2 2 0 0 1 2.582 0l7 5.999A2 2 0 0 1 21 10v9a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z\"></path>",
  "info": "<circle cx=\"12\" cy=\"12\" r=\"10\"></circle><path d=\"M12 16v-4\"></path><path d=\"M12 8h.01\"></path>",
  "languages": "<path d=\"m5 8 6 6\"></path><path d=\"m4 14 6-6 2-3\"></path><path d=\"M2 5h12\"></path><path d=\"M7 2h1\"></path><path d=\"m22 22-5-10-5 10\"></path><path d=\"M14 18h6\"></path>",
  "list-checks": "<path d=\"m3 17 2 2 4-4\"></path><path d=\"m3 7 2 2 4-4\"></path><path d=\"M13 6h8\"></path><path d=\"M13 12h8\"></path><path d=\"M13 18h8\"></path>",
  "locate-fixed": "<line x1=\"2\" x2=\"5\" y1=\"12\" y2=\"12\"></line><line x1=\"19\" x2=\"22\" y1=\"12\" y2=\"12\"></line><line x1=\"12\" x2=\"12\" y1=\"2\" y2=\"5\"></line><line x1=\"12\" x2=\"12\" y1=\"19\" y2=\"22\"></line><circle cx=\"12\" cy=\"12\" r=\"7\"></circle><circle cx=\"12\" cy=\"12\" r=\"3\"></circle>",
  "lock-open": "<rect width=\"18\" height=\"11\" x=\"3\" y=\"11\" rx=\"2\" ry=\"2\"></rect><path d=\"M7 11V7a5 5 0 0 1 9.9-1\"></path>",
  "lock": "<rect width=\"18\" height=\"11\" x=\"3\" y=\"11\" rx=\"2\" ry=\"2\"></rect><path d=\"M7 11V7a5 5 0 0 1 10 0v4\"></path>",
  "map-pin": "<path d=\"M20 10c0 4.993-5.539 10.193-7.399 11.799a1 1 0 0 1-1.202 0C9.539 20.193 4 14.993 4 10a8 8 0 0 1 16 0\"></path><circle cx=\"12\" cy=\"10\" r=\"3\"></circle>",
  "minus": "<path d=\"M5 12h14\"></path>",
  "navigation": "<polygon points=\"3 11 22 2 13 21 11 13 3 11\"></polygon>",
  "pencil": "<path d=\"M21.174 6.812a1 1 0 0 0-3.986-3.987L3.842 16.174a2 2 0 0 0-.5.83l-1.321 4.352a.5.5 0 0 0 .623.622l4.353-1.32a2 2 0 0 0 .83-.497z\"></path><path d=\"m15 5 4 4\"></path>",
  "plus": "<path d=\"M5 12h14\"></path><path d=\"M12 5v14\"></path>",
  "refresh-cw": "<path d=\"M3 12a9 9 0 0 1 9-9 9.75 9.75 0 0 1 6.74 2.74L21 8\"></path><path d=\"M21 3v5h-5\"></path><path d=\"M21 12a9 9 0 0 1-9 9 9.75 9.75 0 0 1-6.74-2.74L3 16\"></path><path d=\"M8 16H3v5\"></path>",
  "route": "<circle cx=\"6\" cy=\"19\" r=\"3\"></circle><path d=\"M9 19h8.5a3.5 3.5 0 0 0 0-7h-11a3.5 3.5 0 0 1 0-7H15\"></path><circle cx=\"18\" cy=\"5\" r=\"3\"></circle>",
  "scan-barcode": "<path d=\"M3 7V5a2 2 0 0 1 2-2h2\"></path><path d=\"M17 3h2a2 2 0 0 1 2 2v2\"></path><path d=\"M21 17v2a2 2 0 0 1-2 2h-2\"></path><path d=\"M7 21H5a2 2 0 0 1-2-2v-2\"></path><path d=\"M8 7v10\"></path><path d=\"M12 7v10\"></path><path d=\"M17 7v10\"></path>",
  "search": "<circle cx=\"11\" cy=\"11\" r=\"8\"></circle><path d=\"m21 21-4.3-4.3\"></path>",
  "settings": "<path d=\"M12.22 2h-.44a2 2 0 0 0-2 2v.18a2 2 0 0 1-1 1.73l-.43.25a2 2 0 0 1-2 0l-.15-.08a2 2 0 0 0-2.73.73l-.22.38a2 2 0 0 0 .73 2.73l.15.1a2 2 0 0 1 1 1.72v.51a2 2 0 0 1-1 1.74l-.15.09a2 2 0 0 0-.73 2.73l.22.38a2 2 0 0 0 2.73.73l.15-.08a2 2 0 0 1 2 0l.43.25a2 2 0 0 1 1 1.73V20a2 2 0 0 0 2 2h.44a2 2 0 0 0 2-2v-.18a2 2 0 0 1 1-1.73l.43-.25a2 2 0 0 1 2 0l.15.08a2 2 0 0 0 2.73-.73l.22-.39a2 2 0 0 0-.73-2.73l-.15-.08a2 2 0 0 1-1-1.74v-.5a2 2 0 0 1 1-1.74l.15-.09a2 2 0 0 0 .73-2.73l-.22-.38a2 2 0 0 0-2.73-.73l-.15.08a2 2 0 0 1-2 0l-.43-.25a2 2 0 0 1-1-1.73V4a2 2 0 0 0-2-2z\"></path><circle cx=\"12\" cy=\"12\" r=\"3\"></circle>",
  "share": "<path d=\"M4 12v8a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-8\"></path><polyline points=\"16 6 12 2 8 6\"></polyline><line x1=\"12\" x2=\"12\" y1=\"2\" y2=\"15\"></line>",
  "shopping-basket": "<path d=\"m15 11-1 9\"></path><path d=\"m19 11-4-7\"></path><path d=\"M2 11h20\"></path><path d=\"m3.5 11 1.6 7.4a2 2 0 0 0 2 1.6h9.8a2 2 0 0 0 2-1.6l1.7-7.4\"></path><path d=\"M4.5 15.5h15\"></path><path d=\"m5 11 4-7\"></path><path d=\"m9 11 1 9\"></path>",
  "shopping-cart": "<circle cx=\"8\" cy=\"21\" r=\"1\"></circle><circle cx=\"19\" cy=\"21\" r=\"1\"></circle><path d=\"M2.05 2.05h2l2.66 12.42a2 2 0 0 0 2 1.58h9.78a2 2 0 0 0 1.95-1.57l1.65-7.43H5.12\"></path>",
  "sliders-horizontal": "<line x1=\"21\" x2=\"14\" y1=\"4\" y2=\"4\"></line><line x1=\"10\" x2=\"3\" y1=\"4\" y2=\"4\"></line><line x1=\"21\" x2=\"12\" y1=\"12\" y2=\"12\"></line><line x1=\"8\" x2=\"3\" y1=\"12\" y2=\"12\"></line><line x1=\"21\" x2=\"16\" y1=\"20\" y2=\"20\"></line><line x1=\"12\" x2=\"3\" y1=\"20\" y2=\"20\"></line><line x1=\"14\" x2=\"14\" y1=\"2\" y2=\"6\"></line><line x1=\"8\" x2=\"8\" y1=\"10\" y2=\"14\"></line><line x1=\"16\" x2=\"16\" y1=\"18\" y2=\"22\"></line>",
  "sparkles": "<path d=\"M9.937 15.5A2 2 0 0 0 8.5 14.063l-6.135-1.582a.5.5 0 0 1 0-.962L8.5 9.936A2 2 0 0 0 9.937 8.5l1.582-6.135a.5.5 0 0 1 .963 0L14.063 8.5A2 2 0 0 0 15.5 9.937l6.135 1.581a.5.5 0 0 1 0 .964L15.5 14.063a2 2 0 0 0-1.437 1.437l-1.582 6.135a.5.5 0 0 1-.963 0z\"></path><path d=\"M20 3v4\"></path><path d=\"M22 5h-4\"></path><path d=\"M4 17v2\"></path><path d=\"M5 18H3\"></path>",
  "store": "<path d=\"m2 7 4.41-4.41A2 2 0 0 1 7.83 2h8.34a2 2 0 0 1 1.42.59L22 7\"></path><path d=\"M4 12v8a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-8\"></path><path d=\"M15 22v-4a2 2 0 0 0-2-2h-2a2 2 0 0 0-2 2v4\"></path><path d=\"M2 7h20\"></path><path d=\"M22 7v3a2 2 0 0 1-2 2a2.7 2.7 0 0 1-1.59-.63.7.7 0 0 0-.82 0A2.7 2.7 0 0 1 16 12a2.7 2.7 0 0 1-1.59-.63.7.7 0 0 0-.82 0A2.7 2.7 0 0 1 12 12a2.7 2.7 0 0 1-1.59-.63.7.7 0 0 0-.82 0A2.7 2.7 0 0 1 8 12a2.7 2.7 0 0 1-1.59-.63.7.7 0 0 0-.82 0A2.7 2.7 0 0 1 4 12a2 2 0 0 1-2-2V7\"></path>",
  "tag": "<path d=\"M12.586 2.586A2 2 0 0 0 11.172 2H4a2 2 0 0 0-2 2v7.172a2 2 0 0 0 .586 1.414l8.704 8.704a2.426 2.426 0 0 0 3.42 0l6.58-6.58a2.426 2.426 0 0 0 0-3.42z\"></path><circle cx=\"7.5\" cy=\"7.5\" r=\".5\" fill=\"currentColor\"></circle>",
  "trash-2": "<path d=\"M3 6h18\"></path><path d=\"M19 6v14c0 1-1 2-2 2H7c-1 0-2-1-2-2V6\"></path><path d=\"M8 6V4c0-1 1-2 2-2h4c1 0 2 1 2 2v2\"></path><line x1=\"10\" x2=\"10\" y1=\"11\" y2=\"17\"></line><line x1=\"14\" x2=\"14\" y1=\"11\" y2=\"17\"></line>",
  "triangle-alert": "<path d=\"m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3\"></path><path d=\"M12 9v4\"></path><path d=\"M12 17h.01\"></path>",
  "wifi-off": "<path d=\"M12 20h.01\"></path><path d=\"M8.5 16.429a5 5 0 0 1 7 0\"></path><path d=\"M5 12.859a10 10 0 0 1 5.17-2.69\"></path><path d=\"M19 12.859a10 10 0 0 0-2.007-1.523\"></path><path d=\"M2 8.82a15 15 0 0 1 4.177-2.643\"></path><path d=\"M22 8.82a15 15 0 0 0-11.288-3.764\"></path><path d=\"m2 2 20 20\"></path>",
  "x": "<path d=\"M18 6 6 18\"></path><path d=\"m6 6 12 12\"></path>"
};
const ICON_NAMES = Object.keys(ICONS);
function Icon({
  name,
  size = 24,
  color = 'currentColor',
  strokeWidth = 2,
  label,
  style
}) {
  const inner = ICONS[name];
  if (!inner) return null;
  return React.createElement('svg', {
    width: size,
    height: size,
    viewBox: '0 0 24 24',
    fill: 'none',
    stroke: color,
    strokeWidth,
    strokeLinecap: 'round',
    strokeLinejoin: 'round',
    role: label ? 'img' : undefined,
    'aria-label': label,
    'aria-hidden': label ? undefined : true,
    style: Object.assign({
      display: 'block',
      flexShrink: 0
    }, style),
    dangerouslySetInnerHTML: {
      __html: inner
    }
  });
}
Object.assign(__ds_scope, { ICON_NAMES, Icon });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/core/Icon.jsx", error: String((e && e.message) || e) }); }

// components/core/Button.jsx
try { (() => {
const {
  useState
} = React;
const SIZES = {
  lg: {
    height: 'var(--control-h-lg)',
    padding: '0 24px',
    font: 'var(--weight-bold) 18px/24px var(--font-text)',
    icon: 22,
    radius: 'var(--radius-md)'
  },
  md: {
    height: 'var(--control-h-md)',
    padding: '0 20px',
    font: 'var(--weight-semibold) 17px/22px var(--font-text)',
    icon: 20,
    radius: 'var(--radius-md)'
  },
  sm: {
    height: 'var(--control-h-sm)',
    padding: '0 14px',
    font: 'var(--weight-semibold) 15px/20px var(--font-text)',
    icon: 18,
    radius: 'var(--radius-pill)'
  }
};
const VARIANTS = {
  primary: {
    background: 'var(--brand)',
    color: 'var(--text-on-brand)',
    border: '2px solid var(--brand)',
    pressed: 'var(--brand-pressed)'
  },
  secondary: {
    background: 'var(--surface-card)',
    color: 'var(--text-strong)',
    border: '2px solid var(--border-strong)',
    pressed: 'var(--surface-pressed)'
  },
  tonal: {
    background: 'var(--brand-soft-strong)',
    color: 'var(--leaf-700)',
    border: '2px solid transparent',
    pressed: 'var(--leaf-200)'
  },
  plain: {
    background: 'transparent',
    color: 'var(--text-link)',
    border: '2px solid transparent',
    pressed: 'var(--surface-pressed)'
  },
  danger: {
    background: 'var(--surface-card)',
    color: 'var(--status-danger-fg)',
    border: '2px solid var(--status-danger-fg)',
    pressed: 'var(--status-danger-bg)'
  }
};
function Button({
  children,
  variant = 'primary',
  size = 'lg',
  block = false,
  icon,
  trailingIcon,
  disabled = false,
  onClick,
  type = 'button',
  style
}) {
  const [pressed, setPressed] = useState(false);
  const s = SIZES[size] || SIZES.lg;
  const v = VARIANTS[variant] || VARIANTS.primary;
  return /*#__PURE__*/React.createElement("button", {
    type: type,
    disabled: disabled,
    onClick: onClick,
    onPointerDown: () => setPressed(true),
    onPointerUp: () => setPressed(false),
    onPointerLeave: () => setPressed(false),
    style: Object.assign({
      display: block ? 'flex' : 'inline-flex',
      width: block ? '100%' : undefined,
      alignItems: 'center',
      justifyContent: 'center',
      gap: 8,
      minHeight: s.height,
      padding: s.padding,
      font: s.font,
      borderRadius: s.radius,
      border: v.border,
      background: pressed && !disabled ? v.pressed : v.background,
      color: v.color,
      cursor: disabled ? 'default' : 'pointer',
      opacity: disabled ? 0.4 : 1,
      transform: pressed && !disabled ? 'scale(var(--press-scale))' : 'none',
      transition: 'transform var(--dur-fast) var(--ease-standard), background var(--dur-fast)',
      WebkitTapHighlightColor: 'transparent',
      textAlign: 'center'
    }, style)
  }, icon ? /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: icon,
    size: s.icon,
    strokeWidth: 2.25
  }) : null, /*#__PURE__*/React.createElement("span", null, children), trailingIcon ? /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: trailingIcon,
    size: s.icon,
    strokeWidth: 2.25
  }) : null);
}
Object.assign(__ds_scope, { Button });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/core/Button.jsx", error: String((e && e.message) || e) }); }

// components/core/IconButton.jsx
try { (() => {
const {
  useState
} = React;
const TONES = {
  plain: {
    bg: 'transparent',
    fg: 'var(--text-link)',
    pressed: 'var(--surface-pressed)'
  },
  filled: {
    bg: 'var(--brand)',
    fg: 'var(--text-on-brand)',
    pressed: 'var(--brand-pressed)'
  },
  tonal: {
    bg: 'var(--brand-soft-strong)',
    fg: 'var(--leaf-700)',
    pressed: 'var(--leaf-200)'
  },
  neutral: {
    bg: 'var(--surface-sunken)',
    fg: 'var(--text-strong)',
    pressed: 'var(--surface-pressed)'
  }
};
function IconButton({
  icon,
  label,
  tone = 'plain',
  size = 48,
  iconSize,
  disabled = false,
  onClick,
  style
}) {
  const [pressed, setPressed] = useState(false);
  const t = TONES[tone] || TONES.plain;
  return /*#__PURE__*/React.createElement("button", {
    type: "button",
    "aria-label": label,
    title: label,
    disabled: disabled,
    onClick: onClick,
    onPointerDown: () => setPressed(true),
    onPointerUp: () => setPressed(false),
    onPointerLeave: () => setPressed(false),
    style: Object.assign({
      width: size,
      height: size,
      borderRadius: 'var(--radius-pill)',
      border: 'none',
      display: 'inline-flex',
      alignItems: 'center',
      justifyContent: 'center',
      background: pressed ? t.pressed : t.bg,
      color: t.fg,
      cursor: 'pointer',
      opacity: disabled ? 0.4 : 1,
      padding: 0,
      transform: pressed ? 'scale(.94)' : 'none',
      transition: 'transform var(--dur-fast) var(--ease-standard)',
      WebkitTapHighlightColor: 'transparent'
    }, style)
  }, /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: icon,
    size: iconSize || Math.round(size * 0.5),
    strokeWidth: 2.25
  }));
}
Object.assign(__ds_scope, { IconButton });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/core/IconButton.jsx", error: String((e && e.message) || e) }); }

// components/core/Wordmark.jsx
try { (() => {
const INK = {
  ink: 'var(--ink-900)',
  brand: 'var(--leaf-700)',
  inverse: '#FFFFFF'
};

// The Loont wordmark: lowercase "loont" set in Bricolage Grotesque 800, closed with an apricot full stop.
// The full stop is the brand idea: one answer, stated plainly.
function Wordmark({
  size = 32,
  tone = 'ink',
  style
}) {
  return /*#__PURE__*/React.createElement("span", {
    "aria-label": "Loont",
    role: "img",
    style: Object.assign({
      display: 'inline-flex',
      alignItems: 'baseline',
      font: '800 ' + size + 'px/1 var(--font-display)',
      letterSpacing: '-0.035em',
      color: INK[tone] || INK.ink,
      fontVariationSettings: '"opsz" 96'
    }, style)
  }, "loont", /*#__PURE__*/React.createElement("span", {
    style: {
      display: 'inline-block',
      width: size * 0.2,
      height: size * 0.2,
      borderRadius: '50%',
      background: 'var(--apricot-500)',
      marginLeft: size * 0.05
    }
  }));
}
Object.assign(__ds_scope, { Wordmark });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/core/Wordmark.jsx", error: String((e && e.message) || e) }); }

// components/display/MatchDot.jsx
try { (() => {
const LABELS = {
  exact: 'Exact match at every store',
  substitute: 'Substitute at one or more stores',
  none: 'Not comparable'
};

// Full = exact match everywhere, half = substitute somewhere, empty = not comparable.
function MatchDot({
  match = 'exact',
  size = 14,
  style
}) {
  const c = 'var(--text-strong)';
  const bg = match === 'exact' ? c : match === 'substitute' ? 'linear-gradient(90deg,' + c + ' 50%, transparent 50%)' : 'transparent';
  return /*#__PURE__*/React.createElement("span", {
    role: "img",
    "aria-label": LABELS[match],
    title: LABELS[match],
    style: Object.assign({
      display: 'inline-block',
      width: size,
      height: size,
      borderRadius: '50%',
      border: '2px solid ' + c,
      background: bg,
      flexShrink: 0
    }, style)
  });
}
Object.assign(__ds_scope, { MatchDot });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/display/MatchDot.jsx", error: String((e && e.message) || e) }); }

// components/display/Money.jsx
try { (() => {
const SIZES = {
  xl: 'var(--weight-heavy) var(--size-money)/var(--lh-money) var(--font-display)',
  lg: 'var(--weight-heavy) 28px/34px var(--font-display)',
  md: 'var(--weight-bold) 18px/24px var(--font-text)',
  sm: 'var(--weight-semibold) 16px/22px var(--font-text)'
};
const TONES = {
  strong: 'var(--text-strong)',
  brand: 'var(--leaf-700)',
  saving: 'var(--saving)',
  muted: 'var(--text-muted)'
};
function formatEuro(amount) {
  return '\u20AC\u00A0' + Number(amount).toFixed(2);
}

// Euro amounts are written "€ 4.10": symbol, thin gap, two decimals, tabular figures.
function Money({
  amount,
  size = 'md',
  tone = 'strong',
  prefix,
  partial = false,
  style
}) {
  return /*#__PURE__*/React.createElement("span", {
    style: Object.assign({
      font: SIZES[size] || SIZES.md,
      color: TONES[tone] || TONES.strong,
      fontVariantNumeric: 'tabular-nums',
      letterSpacing: size === 'xl' || size === 'lg' ? '-0.02em' : 0,
      whiteSpace: 'nowrap'
    }, style)
  }, prefix, formatEuro(amount), partial ? '*' : '');
}
Object.assign(__ds_scope, { formatEuro, Money });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/display/Money.jsx", error: String((e && e.message) || e) }); }

// components/charts/SavingsBars.jsx
try { (() => {
// Vertical bars of saved euros (per followed verdict, per week or per month). The last bar is highlighted.
function SavingsBars({
  data = [],
  height = 120,
  style
}) {
  const max = Math.max.apply(null, data.map(d => d.value).concat([1]));
  return /*#__PURE__*/React.createElement("div", {
    style: Object.assign({
      display: 'grid',
      gridTemplateColumns: 'repeat(' + data.length + ', minmax(0,1fr))',
      gap: 10,
      alignItems: 'end'
    }, style)
  }, data.map((d, i) => {
    const last = i === data.length - 1;
    return /*#__PURE__*/React.createElement("div", {
      key: i,
      style: {
        display: 'flex',
        flexDirection: 'column',
        alignItems: 'center',
        gap: 6
      }
    }, /*#__PURE__*/React.createElement("span", {
      style: {
        font: '700 14px/18px var(--font-text)',
        color: last ? 'var(--leaf-700)' : 'var(--text-body)',
        fontVariantNumeric: 'tabular-nums',
        whiteSpace: 'nowrap'
      }
    }, __ds_scope.formatEuro(d.value)), /*#__PURE__*/React.createElement("span", {
      style: {
        width: '100%',
        maxWidth: 56,
        height: Math.max(6, d.value / max * height),
        borderRadius: '10px 10px 4px 4px',
        background: last ? 'var(--brand)' : 'var(--leaf-200)'
      }
    }), /*#__PURE__*/React.createElement("span", {
      style: {
        font: 'var(--type-caption)',
        color: 'var(--text-muted)',
        textAlign: 'center'
      }
    }, d.label));
  }));
}
Object.assign(__ds_scope, { SavingsBars });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/charts/SavingsBars.jsx", error: String((e && e.message) || e) }); }

// components/charts/StoreBars.jsx
try { (() => {
// Your list, totalled at every store, as horizontal bars. Bars start at a stated baseline so small differences stay visible.
function StoreBars({
  stores = [],
  usual,
  baseline,
  style
}) {
  const priced = stores.filter(s => !s.noPrices);
  const max = Math.max.apply(null, priced.map(s => s.total));
  const min = Math.min.apply(null, priced.map(s => s.total));
  const base = baseline != null ? baseline : Math.max(0, Math.floor((min - (max - min)) / 10) * 10);
  const usualTotal = (priced.find(s => s.name === usual) || {}).total;
  return /*#__PURE__*/React.createElement("div", {
    style: Object.assign({
      display: 'flex',
      flexDirection: 'column',
      gap: 16
    }, style)
  }, stores.map(s => {
    const pct = s.noPrices ? 0 : Math.max(4, (s.total - base) / (max - base) * 100);
    const diff = usualTotal != null && !s.noPrices && s.name !== usual ? s.total - usualTotal : null;
    const fill = s.isVerdict ? 'var(--brand)' : s.isUsual ? 'var(--ink-700)' : 'var(--leaf-200)';
    return /*#__PURE__*/React.createElement("div", {
      key: s.name,
      style: {
        display: 'grid',
        gridTemplateColumns: 'minmax(0,1fr) auto',
        columnGap: 12,
        rowGap: 6,
        alignItems: 'center'
      }
    }, /*#__PURE__*/React.createElement("span", {
      style: {
        display: 'flex',
        alignItems: 'center',
        gap: 8,
        minWidth: 0
      }
    }, /*#__PURE__*/React.createElement("span", {
      style: {
        font: '700 17px/22px var(--font-text)',
        color: s.noPrices ? 'var(--text-muted)' : 'var(--text-strong)'
      }
    }, s.name), s.isVerdict ? /*#__PURE__*/React.createElement("span", {
      style: {
        font: '700 12px/16px var(--font-text)',
        color: 'var(--text-on-brand)',
        background: 'var(--brand)',
        borderRadius: 999,
        padding: '2px 8px'
      }
    }, "verdict") : null, s.isUsual ? /*#__PURE__*/React.createElement("span", {
      style: {
        font: '700 12px/16px var(--font-text)',
        color: 'var(--text-body)',
        border: '1.5px solid var(--border-default)',
        borderRadius: 999,
        padding: '1px 8px'
      }
    }, "usual") : null), /*#__PURE__*/React.createElement("span", {
      style: {
        font: (s.isVerdict ? '800' : '600') + ' 17px/22px var(--font-text)',
        color: s.noPrices ? 'var(--text-faint)' : 'var(--text-strong)',
        fontVariantNumeric: 'tabular-nums',
        textAlign: 'right'
      }
    }, s.noPrices ? '\u2014' : __ds_scope.formatEuro(s.total) + (s.partial ? '*' : '')), /*#__PURE__*/React.createElement("span", {
      style: {
        gridColumn: '1 / -1',
        height: 14,
        borderRadius: 7,
        background: 'var(--surface-sunken)',
        position: 'relative',
        overflow: 'hidden',
        border: s.noPrices ? '1.5px dashed var(--border-default)' : 'none'
      }
    }, s.noPrices ? null : /*#__PURE__*/React.createElement("span", {
      style: {
        position: 'absolute',
        left: 0,
        top: 0,
        bottom: 0,
        width: pct + '%',
        borderRadius: 7,
        background: s.partial ? 'repeating-linear-gradient(135deg,' + fill + ' 0 6px, var(--leaf-100) 6px 9px)' : fill,
        transition: 'width var(--dur-slow) var(--ease-standard)'
      }
    })), /*#__PURE__*/React.createElement("span", {
      style: {
        gridColumn: '1 / -1',
        display: 'flex',
        justifyContent: 'space-between',
        gap: 8,
        font: 'var(--type-footnote)',
        color: 'var(--text-muted)'
      }
    }, /*#__PURE__*/React.createElement("span", null, s.noPrices ? s.note || 'No prices available' : [s.matched, s.note, s.distance].filter(Boolean).join(' \u00B7 ')), diff != null ? /*#__PURE__*/React.createElement("span", {
      style: {
        fontWeight: 700,
        color: diff < 0 ? 'var(--leaf-700)' : 'var(--text-muted)',
        whiteSpace: 'nowrap'
      }
    }, diff < 0 ? __ds_scope.formatEuro(-diff) + ' less' : __ds_scope.formatEuro(diff) + ' more') : null));
  }), /*#__PURE__*/React.createElement("span", {
    style: {
      font: 'var(--type-caption)',
      color: 'var(--text-faint)'
    }
  }, 'Bars start at ' + __ds_scope.formatEuro(base) + '.', usual ? ' Differences compared with ' + usual + ', your usual store.' : ''));
}
Object.assign(__ds_scope, { StoreBars });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/charts/StoreBars.jsx", error: String((e && e.message) || e) }); }

// components/charts/ThresholdMeter.jsx
try { (() => {
// Shows the saving against the user's own threshold: past the marker = worth the trip.
function ThresholdMeter({
  saving = 0,
  threshold = 3,
  store,
  style
}) {
  const max = Math.max(saving, threshold) * 1.5;
  const pass = saving >= threshold;
  const sp = Math.min(100, saving / max * 100),
    tp = threshold / max * 100;
  return /*#__PURE__*/React.createElement("div", {
    style: Object.assign({
      display: 'flex',
      flexDirection: 'column',
      gap: 10
    }, style)
  }, /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      justifyContent: 'space-between',
      alignItems: 'baseline',
      gap: 12
    }
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      font: 'var(--type-callout)',
      color: 'var(--text-body)'
    }
  }, store ? 'Saving at ' + store : 'Saving'), /*#__PURE__*/React.createElement("span", {
    style: {
      font: '800 22px/28px var(--font-display)',
      color: pass ? 'var(--leaf-700)' : 'var(--text-strong)',
      fontVariantNumeric: 'tabular-nums'
    }
  }, __ds_scope.formatEuro(saving))), /*#__PURE__*/React.createElement("div", {
    style: {
      position: 'relative',
      height: 20,
      borderRadius: 10,
      background: 'var(--surface-sunken)'
    }
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      position: 'absolute',
      left: 0,
      top: 0,
      bottom: 0,
      width: sp + '%',
      borderRadius: 10,
      background: pass ? 'var(--brand)' : 'var(--ink-400)',
      transition: 'width var(--dur-slow) var(--ease-standard)'
    }
  }), /*#__PURE__*/React.createElement("span", {
    style: {
      position: 'absolute',
      left: tp + '%',
      top: -6,
      bottom: -6,
      width: 3,
      marginLeft: -1.5,
      borderRadius: 2,
      background: 'var(--ink-900)'
    }
  })), /*#__PURE__*/React.createElement("div", {
    style: {
      position: 'relative',
      height: 20
    }
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      position: 'absolute',
      left: tp + '%',
      transform: 'translateX(-50%)',
      whiteSpace: 'nowrap',
      font: '600 13px/18px var(--font-text)',
      color: 'var(--text-strong)'
    }
  }, 'Your threshold ' + __ds_scope.formatEuro(threshold))));
}
Object.assign(__ds_scope, { ThresholdMeter });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/charts/ThresholdMeter.jsx", error: String((e && e.message) || e) }); }

// components/charts/WeekStrip.jsx
try { (() => {
// Which store was cheapest for a list, week by week. Green tile = another store beat your usual one.
function WeekStrip({
  weeks = [],
  usual,
  style
}) {
  return /*#__PURE__*/React.createElement("div", {
    style: Object.assign({
      display: 'grid',
      gridTemplateColumns: weeks.length >= 4 ? 'repeat(2, minmax(0,1fr))' : 'repeat(' + weeks.length + ', minmax(0,1fr))',
      gap: 8
    }, style)
  }, weeks.map((w, i) => {
    const other = w.store !== usual;
    return /*#__PURE__*/React.createElement("div", {
      key: i,
      style: {
        borderRadius: 'var(--radius-md)',
        padding: '10px 10px 12px',
        background: other ? 'var(--leaf-50)' : 'var(--surface-sunken)',
        border: '1.5px solid ' + (other ? 'var(--leaf-200)' : 'var(--border-hairline)'),
        display: 'flex',
        flexDirection: 'column',
        gap: 4,
        minWidth: 0
      }
    }, /*#__PURE__*/React.createElement("span", {
      style: {
        font: 'var(--type-caption)',
        color: 'var(--text-muted)'
      }
    }, w.label), /*#__PURE__*/React.createElement("span", {
      style: {
        font: '800 18px/22px var(--font-display)',
        color: other ? 'var(--leaf-700)' : 'var(--text-strong)',
        overflowWrap: 'anywhere'
      }
    }, w.store), /*#__PURE__*/React.createElement("span", {
      style: {
        font: '600 13px/18px var(--font-text)',
        color: other ? 'var(--leaf-700)' : 'var(--text-muted)',
        fontVariantNumeric: 'tabular-nums'
      }
    }, other ? __ds_scope.formatEuro(w.saving) + ' less' : 'cheapest'));
  }));
}
Object.assign(__ds_scope, { WeekStrip });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/charts/WeekStrip.jsx", error: String((e && e.message) || e) }); }

// components/display/Pill.jsx
try { (() => {
const TONES = {
  yes: {
    bg: 'var(--brand)',
    fg: 'var(--text-on-brand)',
    bd: 'var(--brand)'
  },
  no: {
    bg: 'var(--surface-card)',
    fg: 'var(--text-strong)',
    bd: 'var(--border-strong)'
  },
  neutral: {
    bg: 'var(--surface-sunken)',
    fg: 'var(--text-body)',
    bd: 'transparent'
  },
  outline: {
    bg: 'transparent',
    fg: 'var(--text-body)',
    bd: 'var(--border-default)'
  },
  saving: {
    bg: 'var(--saving-soft)',
    fg: 'var(--saving)',
    bd: 'transparent'
  },
  stale: {
    bg: 'var(--status-stale-bg)',
    fg: 'var(--status-stale-fg)',
    bd: 'transparent'
  },
  danger: {
    bg: 'var(--status-danger-bg)',
    fg: 'var(--status-danger-fg)',
    bd: 'transparent'
  },
  info: {
    bg: 'var(--status-info-bg)',
    fg: 'var(--status-info-fg)',
    bd: 'transparent'
  },
  brand: {
    bg: 'var(--brand-soft-strong)',
    fg: 'var(--leaf-700)',
    bd: 'transparent'
  }
};
function Pill({
  children,
  tone = 'neutral',
  size = 'md',
  icon,
  style
}) {
  const t = TONES[tone] || TONES.neutral;
  const sm = size === 'sm';
  return /*#__PURE__*/React.createElement("span", {
    style: Object.assign({
      display: 'inline-flex',
      alignItems: 'center',
      gap: 5,
      whiteSpace: 'nowrap',
      borderRadius: 'var(--radius-pill)',
      padding: sm ? '2px 9px' : '5px 12px',
      font: (sm ? '600 13px/18px' : '700 14px/20px') + ' var(--font-text)',
      background: t.bg,
      color: t.fg,
      border: '1.5px solid ' + t.bd
    }, style)
  }, icon ? /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: icon,
    size: sm ? 13 : 15,
    strokeWidth: 2.5
  }) : null, children);
}
Object.assign(__ds_scope, { Pill });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/display/Pill.jsx", error: String((e && e.message) || e) }); }

// components/display/PriceAge.jsx
try { (() => {
// Every price shows its age. Fresh = quiet grey; stale (> 48 h) = amber with the date.
function PriceAge({
  time = '06:10',
  label = 'Prices',
  day = 'today',
  stale = false,
  staleText,
  style
}) {
  if (stale) {
    return /*#__PURE__*/React.createElement("span", {
      style: Object.assign({
        display: 'inline-flex',
        alignItems: 'center',
        gap: 6,
        font: '700 13px/18px var(--font-text)',
        color: 'var(--status-stale-fg)',
        background: 'var(--status-stale-bg)',
        borderRadius: 'var(--radius-pill)',
        padding: '3px 10px'
      }, style)
    }, /*#__PURE__*/React.createElement(__ds_scope.Icon, {
      name: "triangle-alert",
      size: 14,
      strokeWidth: 2.5
    }), staleText || 'Stale');
  }
  return /*#__PURE__*/React.createElement("span", {
    style: Object.assign({
      display: 'inline-flex',
      alignItems: 'center',
      gap: 5,
      font: '500 14px/20px var(--font-text)',
      color: 'var(--text-muted)',
      fontVariantNumeric: 'tabular-nums'
    }, style)
  }, /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: "clock",
    size: 14,
    strokeWidth: 2.25
  }), label, " ", day, " ", time);
}
Object.assign(__ds_scope, { PriceAge });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/display/PriceAge.jsx", error: String((e && e.message) || e) }); }

// components/feedback/Notice.jsx
try { (() => {
const TONES = {
  info: {
    bg: 'var(--status-info-bg)',
    fg: 'var(--status-info-fg)',
    icon: 'info'
  },
  stale: {
    bg: 'var(--status-stale-bg)',
    fg: 'var(--status-stale-fg)',
    icon: 'triangle-alert'
  },
  offline: {
    bg: 'var(--surface-sunken)',
    fg: 'var(--text-body)',
    icon: 'wifi-off'
  },
  danger: {
    bg: 'var(--status-danger-bg)',
    fg: 'var(--status-danger-fg)',
    icon: 'circle-slash'
  }
};

// Edge-state card shown inside a screen: no prices yet, prices out of date, too few to compare.
function Notice({
  tone = 'info',
  title,
  children,
  actionLabel,
  onAction,
  icon,
  style
}) {
  const t = TONES[tone] || TONES.info;
  return /*#__PURE__*/React.createElement("section", {
    style: Object.assign({
      display: 'flex',
      gap: 14,
      padding: 18,
      borderRadius: 'var(--radius-lg)',
      background: t.bg
    }, style)
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      color: t.fg,
      flexShrink: 0,
      paddingTop: 1
    }
  }, /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: icon || t.icon,
    size: 24,
    strokeWidth: 2.25
  })), /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      flexDirection: 'column',
      gap: 6,
      minWidth: 0,
      alignItems: 'flex-start'
    }
  }, title ? /*#__PURE__*/React.createElement("h4", {
    style: {
      margin: 0,
      font: 'var(--type-headline)',
      fontWeight: 700,
      color: 'var(--text-strong)'
    }
  }, title) : null, /*#__PURE__*/React.createElement("p", {
    style: {
      margin: 0,
      font: 'var(--type-callout)',
      color: 'var(--text-body)',
      textWrap: 'pretty'
    }
  }, children), actionLabel ? /*#__PURE__*/React.createElement(__ds_scope.Button, {
    variant: "secondary",
    size: "sm",
    onClick: onAction,
    style: {
      marginTop: 6
    }
  }, actionLabel) : null));
}
Object.assign(__ds_scope, { Notice });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/feedback/Notice.jsx", error: String((e && e.message) || e) }); }

// components/feedback/Sheet.jsx
try { (() => {
// Bottom sheet (iOS .presentationDetents). Render inside a positioned screen container.
function Sheet({
  open = false,
  title,
  onClose,
  children,
  style
}) {
  return /*#__PURE__*/React.createElement("div", {
    "aria-hidden": !open,
    style: {
      position: 'absolute',
      inset: 0,
      zIndex: 40,
      pointerEvents: open ? 'auto' : 'none'
    }
  }, /*#__PURE__*/React.createElement("div", {
    onClick: onClose,
    style: {
      position: 'absolute',
      inset: 0,
      background: 'rgba(29,42,36,.35)',
      opacity: open ? 1 : 0,
      transition: 'opacity var(--dur-base)'
    }
  }), /*#__PURE__*/React.createElement("div", {
    role: "dialog",
    "aria-label": title,
    style: Object.assign({
      position: 'absolute',
      left: 0,
      right: 0,
      bottom: 0,
      background: 'var(--bg-app)',
      borderRadius: '28px 28px 0 0',
      boxShadow: 'var(--shadow-sheet)',
      padding: '10px 20px 34px',
      transform: open ? 'none' : 'translateY(105%)',
      transition: 'transform var(--dur-slow) var(--ease-standard)',
      display: 'flex',
      flexDirection: 'column',
      gap: 16
    }, style)
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      alignSelf: 'center',
      width: 40,
      height: 5,
      borderRadius: 3,
      background: 'var(--cream-300)'
    }
  }), title ? /*#__PURE__*/React.createElement("h3", {
    style: {
      margin: 0,
      font: 'var(--type-title)',
      color: 'var(--text-strong)'
    }
  }, title) : null, children));
}
Object.assign(__ds_scope, { Sheet });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/feedback/Sheet.jsx", error: String((e && e.message) || e) }); }

// components/forms/CheckRow.jsx
try { (() => {
// Aisle checklist item: big round tick target; ticked items go quiet and struck through.
function CheckRow({
  label,
  detail,
  checked = false,
  onChange,
  style
}) {
  return /*#__PURE__*/React.createElement("button", {
    type: "button",
    role: "checkbox",
    "aria-checked": checked,
    onClick: () => onChange && onChange(!checked),
    style: Object.assign({
      display: 'flex',
      alignItems: 'center',
      gap: 14,
      width: '100%',
      minHeight: 'var(--row-min-h)',
      padding: '10px var(--row-padding-x)',
      border: 'none',
      background: 'transparent',
      textAlign: 'left',
      cursor: 'pointer'
    }, style)
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      width: 30,
      height: 30,
      borderRadius: '50%',
      flexShrink: 0,
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center',
      border: checked ? 'none' : '2px solid var(--border-default)',
      background: checked ? 'var(--brand)' : 'var(--surface-card)',
      color: 'var(--text-on-brand)',
      transition: 'background var(--dur-fast)'
    }
  }, checked ? /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: "check",
    size: 18,
    strokeWidth: 3
  }) : null), /*#__PURE__*/React.createElement("span", {
    style: {
      flex: 1,
      minWidth: 0
    }
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      display: 'block',
      font: 'var(--type-body)',
      fontWeight: 600,
      color: checked ? 'var(--text-faint)' : 'var(--text-strong)',
      textDecoration: checked ? 'line-through' : 'none'
    }
  }, label), detail ? /*#__PURE__*/React.createElement("span", {
    style: {
      display: 'block',
      font: 'var(--type-footnote)',
      color: 'var(--text-muted)'
    }
  }, detail) : null));
}
Object.assign(__ds_scope, { CheckRow });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/forms/CheckRow.jsx", error: String((e && e.message) || e) }); }

// components/forms/ChoiceRow.jsx
try { (() => {
// Single-choice row for set-up and settings pickers ("Where do you usually shop?").
function ChoiceRow({
  label,
  detail,
  selected = false,
  icon,
  onSelect,
  style
}) {
  return /*#__PURE__*/React.createElement("button", {
    type: "button",
    role: "radio",
    "aria-checked": selected,
    onClick: onSelect,
    style: Object.assign({
      display: 'flex',
      alignItems: 'center',
      gap: 14,
      width: '100%',
      minHeight: 'var(--row-min-h)',
      padding: '10px var(--row-padding-x)',
      border: 'none',
      background: selected ? 'var(--brand-soft)' : 'transparent',
      textAlign: 'left',
      cursor: 'pointer'
    }, style)
  }, icon ? /*#__PURE__*/React.createElement("span", {
    style: {
      color: selected ? 'var(--leaf-700)' : 'var(--text-muted)'
    }
  }, /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: icon,
    size: 24
  })) : null, /*#__PURE__*/React.createElement("span", {
    style: {
      flex: 1,
      minWidth: 0
    }
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      display: 'block',
      font: 'var(--type-body)',
      fontWeight: selected ? 700 : 500,
      color: 'var(--text-strong)'
    }
  }, label), detail ? /*#__PURE__*/React.createElement("span", {
    style: {
      display: 'block',
      font: 'var(--type-footnote)',
      color: 'var(--text-muted)'
    }
  }, detail) : null), /*#__PURE__*/React.createElement("span", {
    style: {
      width: 28,
      height: 28,
      borderRadius: '50%',
      flexShrink: 0,
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center',
      border: selected ? 'none' : '2px solid var(--border-default)',
      background: selected ? 'var(--brand)' : 'transparent',
      color: 'var(--text-on-brand)'
    }
  }, selected ? /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: "check",
    size: 17,
    strokeWidth: 3
  }) : null));
}
Object.assign(__ds_scope, { ChoiceRow });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/forms/ChoiceRow.jsx", error: String((e && e.message) || e) }); }

// components/forms/QuantityStepper.jsx
try { (() => {
function StepBtn({
  icon,
  label,
  onClick,
  disabled
}) {
  return /*#__PURE__*/React.createElement("button", {
    type: "button",
    "aria-label": label,
    disabled: disabled,
    onClick: onClick,
    style: {
      width: 40,
      height: 40,
      borderRadius: '50%',
      border: 'none',
      background: 'var(--surface-card)',
      color: 'var(--text-strong)',
      boxShadow: 'var(--shadow-card)',
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center',
      cursor: 'pointer',
      opacity: disabled ? 0.35 : 1,
      padding: 0
    }
  }, /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: icon,
    size: 20,
    strokeWidth: 2.5
  }));
}

// Quantity with big − / + targets. unit "×" for pieces, or "kg", "g", "L".
function QuantityStepper({
  value = 1,
  unit = '\u00D7',
  prefix,
  min = 0,
  max = 99,
  step = 1,
  onChange,
  style
}) {
  const set = v => onChange && onChange(Math.max(min, Math.min(max, Math.round(v * 10) / 10)));
  return /*#__PURE__*/React.createElement("span", {
    style: Object.assign({
      display: 'inline-flex',
      alignItems: 'center',
      gap: 4,
      padding: 4,
      borderRadius: 'var(--radius-pill)',
      background: 'var(--surface-sunken)'
    }, style)
  }, /*#__PURE__*/React.createElement(StepBtn, {
    icon: min === 0 && value - step <= min ? 'trash-2' : 'minus',
    label: "Less",
    onClick: () => set(value - step),
    disabled: value <= min
  }), /*#__PURE__*/React.createElement("span", {
    style: {
      minWidth: 48,
      textAlign: 'center',
      font: '700 18px/24px var(--font-text)',
      color: 'var(--text-strong)',
      fontVariantNumeric: 'tabular-nums'
    }
  }, prefix ? prefix + ' ' : '', value, unit ? ' ' + unit : ''), /*#__PURE__*/React.createElement(StepBtn, {
    icon: "plus",
    label: "More",
    onClick: () => set(value + step),
    disabled: value >= max
  }));
}
Object.assign(__ds_scope, { QuantityStepper });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/forms/QuantityStepper.jsx", error: String((e && e.message) || e) }); }

// components/forms/SearchField.jsx
try { (() => {
function SearchField({
  value,
  placeholder = 'Search a product, e.g. semi-skimmed milk',
  onChange,
  onScan,
  style
}) {
  return /*#__PURE__*/React.createElement("label", {
    style: Object.assign({
      display: 'flex',
      alignItems: 'center',
      gap: 10,
      minHeight: 52,
      padding: '0 8px 0 16px',
      borderRadius: 'var(--radius-md)',
      background: 'var(--surface-sunken)',
      border: '1.5px solid var(--border-hairline)',
      color: 'var(--text-muted)'
    }, style)
  }, /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: "search",
    size: 22,
    strokeWidth: 2.25
  }), /*#__PURE__*/React.createElement("input", {
    value: value,
    placeholder: placeholder,
    onChange: e => onChange && onChange(e.target.value),
    style: {
      flex: 1,
      minWidth: 0,
      border: 'none',
      outline: 'none',
      background: 'transparent',
      font: 'var(--type-body)',
      color: 'var(--text-strong)',
      padding: '13px 0'
    }
  }), onScan ? /*#__PURE__*/React.createElement("button", {
    type: "button",
    "aria-label": "Scan a barcode",
    onClick: onScan,
    style: {
      width: 44,
      height: 44,
      border: 'none',
      background: 'transparent',
      color: 'var(--text-link)',
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center',
      cursor: 'pointer'
    }
  }, /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: "scan-barcode",
    size: 22
  })) : null);
}
Object.assign(__ds_scope, { SearchField });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/forms/SearchField.jsx", error: String((e && e.message) || e) }); }

// components/forms/Segmented.jsx
try { (() => {
function Segmented({
  options = [],
  value,
  onChange,
  style
}) {
  return /*#__PURE__*/React.createElement("div", {
    role: "tablist",
    style: Object.assign({
      display: 'flex',
      padding: 3,
      gap: 2,
      borderRadius: 'var(--radius-sm)',
      background: 'var(--surface-pressed)'
    }, style)
  }, options.map(o => {
    const id = typeof o === 'string' ? o : o.value;
    const lab = typeof o === 'string' ? o : o.label;
    const on = id === value;
    return /*#__PURE__*/React.createElement("button", {
      key: id,
      role: "tab",
      "aria-selected": on,
      type: "button",
      onClick: () => onChange && onChange(id),
      style: {
        flex: 1,
        minHeight: 40,
        border: 'none',
        borderRadius: 8,
        cursor: 'pointer',
        font: (on ? '700' : '600') + ' 15px/20px var(--font-text)',
        color: on ? 'var(--text-strong)' : 'var(--text-muted)',
        background: on ? 'var(--surface-card)' : 'transparent',
        boxShadow: on ? 'var(--shadow-card)' : 'none'
      }
    }, lab);
  }));
}
Object.assign(__ds_scope, { Segmented });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/forms/Segmented.jsx", error: String((e && e.message) || e) }); }

// components/forms/Switch.jsx
try { (() => {
function Switch({
  checked = false,
  onChange,
  label,
  disabled = false,
  style
}) {
  return /*#__PURE__*/React.createElement("button", {
    type: "button",
    role: "switch",
    "aria-checked": checked,
    "aria-label": label,
    disabled: disabled,
    onClick: () => onChange && onChange(!checked),
    style: Object.assign({
      width: 56,
      height: 34,
      borderRadius: 999,
      border: 'none',
      padding: 3,
      background: checked ? 'var(--brand)' : 'var(--cream-300)',
      cursor: 'pointer',
      opacity: disabled ? 0.4 : 1,
      transition: 'background var(--dur-base)',
      flexShrink: 0
    }, style)
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      display: 'block',
      width: 28,
      height: 28,
      borderRadius: '50%',
      background: '#fff',
      boxShadow: '0 2px 4px rgba(0,0,0,.18)',
      transform: checked ? 'translateX(22px)' : 'none',
      transition: 'transform var(--dur-base) var(--ease-spring)'
    }
  }));
}
Object.assign(__ds_scope, { Switch });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/forms/Switch.jsx", error: String((e && e.message) || e) }); }

// components/forms/TextField.jsx
try { (() => {
function TextField({
  label,
  value,
  placeholder,
  hint,
  onChange,
  type = 'text',
  style
}) {
  return /*#__PURE__*/React.createElement("label", {
    style: Object.assign({
      display: 'flex',
      flexDirection: 'column',
      gap: 6
    }, style)
  }, label ? /*#__PURE__*/React.createElement("span", {
    style: {
      font: '600 15px/20px var(--font-text)',
      color: 'var(--text-strong)'
    }
  }, label) : null, /*#__PURE__*/React.createElement("input", {
    type: type,
    value: value,
    placeholder: placeholder,
    onChange: e => onChange && onChange(e.target.value),
    style: {
      minHeight: 52,
      padding: '0 16px',
      borderRadius: 'var(--radius-md)',
      border: '1.5px solid var(--border-default)',
      background: 'var(--surface-card)',
      font: 'var(--type-body)',
      color: 'var(--text-strong)',
      outline: 'none'
    }
  }), hint ? /*#__PURE__*/React.createElement("span", {
    style: {
      font: 'var(--type-footnote)',
      color: 'var(--text-muted)'
    }
  }, hint) : null);
}
Object.assign(__ds_scope, { TextField });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/forms/TextField.jsx", error: String((e && e.message) || e) }); }

// components/lists/GroupedSection.jsx
try { (() => {
// iOS inset-grouped section: optional header and footer, white rounded card, hairline dividers between rows.
function GroupedSection({
  header,
  footer,
  children,
  inset = 16,
  style
}) {
  const rows = React.Children.toArray(children).filter(Boolean);
  return /*#__PURE__*/React.createElement("section", {
    style: Object.assign({
      display: 'flex',
      flexDirection: 'column',
      gap: 8
    }, style)
  }, header ? /*#__PURE__*/React.createElement("h3", {
    style: {
      margin: '0 ' + inset + 'px',
      font: '700 14px/20px var(--font-text)',
      letterSpacing: 'var(--tracking-caps)',
      textTransform: 'uppercase',
      color: 'var(--text-muted)'
    }
  }, header) : null, /*#__PURE__*/React.createElement("div", {
    style: {
      background: 'var(--surface-card)',
      borderRadius: 'var(--radius-lg)',
      boxShadow: 'var(--shadow-card)',
      overflow: 'hidden'
    }
  }, rows.map((r, i) => /*#__PURE__*/React.createElement("div", {
    key: i,
    style: {
      borderTop: i ? '1px solid var(--border-hairline)' : 'none',
      marginLeft: i ? 0 : 0
    }
  }, r))), footer ? /*#__PURE__*/React.createElement("p", {
    style: {
      margin: '0 ' + inset + 'px',
      font: 'var(--type-footnote)',
      color: 'var(--text-muted)',
      textWrap: 'pretty'
    }
  }, footer) : null);
}
Object.assign(__ds_scope, { GroupedSection });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/lists/GroupedSection.jsx", error: String((e && e.message) || e) }); }

// components/lists/ListRow.jsx
try { (() => {
const {
  useState
} = React;
// Generic tappable row. leading: an icon name (shown in a tinted tile) or any node.
function ListRow({
  title,
  subtitle,
  leading,
  leadingTone = 'brand',
  value,
  trailing,
  accessory = 'chevron',
  onClick,
  destructive = false,
  disabled = false,
  style
}) {
  const [pressed, setPressed] = useState(false);
  const tiles = {
    brand: ['var(--brand-soft-strong)', 'var(--leaf-700)'],
    neutral: ['var(--surface-sunken)', 'var(--text-body)'],
    saving: ['var(--saving-soft)', 'var(--saving)']
  };
  const tile = tiles[leadingTone] || tiles.brand;
  const Tag = onClick ? 'button' : 'div';
  return /*#__PURE__*/React.createElement(Tag, {
    type: onClick ? 'button' : undefined,
    onClick: disabled ? undefined : onClick,
    onPointerDown: () => onClick && setPressed(true),
    onPointerUp: () => setPressed(false),
    onPointerLeave: () => setPressed(false),
    style: Object.assign({
      display: 'flex',
      alignItems: 'center',
      gap: 14,
      width: '100%',
      minHeight: 'var(--row-min-h)',
      padding: '10px var(--row-padding-x)',
      border: 'none',
      background: pressed ? 'var(--surface-pressed)' : 'transparent',
      textAlign: 'left',
      cursor: onClick && !disabled ? 'pointer' : 'default',
      opacity: disabled ? 0.45 : 1,
      font: 'inherit'
    }, style)
  }, typeof leading === 'string' ? /*#__PURE__*/React.createElement("span", {
    style: {
      width: 36,
      height: 36,
      borderRadius: 10,
      background: tile[0],
      color: tile[1],
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center',
      flexShrink: 0
    }
  }, /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: leading,
    size: 20,
    strokeWidth: 2.25
  })) : leading || null, /*#__PURE__*/React.createElement("span", {
    style: {
      flex: 1,
      minWidth: 0
    }
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      display: 'block',
      font: 'var(--type-body)',
      fontWeight: 600,
      color: destructive ? 'var(--status-danger-fg)' : 'var(--text-strong)',
      textWrap: 'pretty'
    }
  }, title), subtitle ? /*#__PURE__*/React.createElement("span", {
    style: {
      display: 'block',
      font: 'var(--type-footnote)',
      color: 'var(--text-muted)',
      marginTop: 1
    }
  }, subtitle) : null), value != null ? /*#__PURE__*/React.createElement("span", {
    style: {
      font: 'var(--type-callout)',
      color: 'var(--text-muted)',
      textAlign: 'right'
    }
  }, value) : null, trailing || null, accessory === 'chevron' && onClick ? /*#__PURE__*/React.createElement("span", {
    style: {
      color: 'var(--text-faint)'
    }
  }, /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: "chevron-right",
    size: 20,
    strokeWidth: 2.5
  })) : null);
}
Object.assign(__ds_scope, { ListRow });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/lists/ListRow.jsx", error: String((e && e.message) || e) }); }

// components/navigation/NavBar.jsx
try { (() => {
// large: big left-aligned title (tab roots). inline: back button + centred title (pushed screens).
function NavBar({
  title,
  variant = 'large',
  backLabel,
  onBack,
  trailing,
  subtitle,
  style
}) {
  if (variant === 'inline') {
    return /*#__PURE__*/React.createElement("header", {
      style: Object.assign({
        display: 'grid',
        gridTemplateColumns: '1fr auto 1fr',
        alignItems: 'center',
        minHeight: 'var(--navbar-h)',
        padding: '0 8px'
      }, style)
    }, /*#__PURE__*/React.createElement("span", null, onBack ? /*#__PURE__*/React.createElement("button", {
      type: "button",
      onClick: onBack,
      style: {
        display: 'inline-flex',
        alignItems: 'center',
        gap: 2,
        minHeight: 44,
        padding: '0 8px 0 2px',
        border: 'none',
        background: 'transparent',
        color: 'var(--text-link)',
        font: '600 17px/22px var(--font-text)',
        cursor: 'pointer'
      }
    }, /*#__PURE__*/React.createElement(__ds_scope.Icon, {
      name: "chevron-left",
      size: 26,
      strokeWidth: 2.5
    }), backLabel || 'Back') : null), /*#__PURE__*/React.createElement("span", {
      style: {
        font: '700 17px/22px var(--font-text)',
        color: 'var(--text-strong)',
        textAlign: 'center',
        whiteSpace: 'nowrap'
      }
    }, title), /*#__PURE__*/React.createElement("span", {
      style: {
        display: 'flex',
        justifyContent: 'flex-end',
        alignItems: 'center',
        gap: 4,
        paddingRight: 8
      }
    }, trailing));
  }
  return /*#__PURE__*/React.createElement("header", {
    style: Object.assign({
      padding: '6px var(--screen-margin) 10px'
    }, style)
  }, /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      justifyContent: 'flex-end',
      alignItems: 'center',
      minHeight: trailing ? 44 : 12,
      gap: 4
    }
  }, trailing), /*#__PURE__*/React.createElement("h1", {
    style: {
      margin: 0,
      font: 'var(--type-large-title)',
      letterSpacing: 'var(--tracking-display)',
      color: 'var(--text-strong)'
    }
  }, title), subtitle ? /*#__PURE__*/React.createElement("p", {
    style: {
      margin: '4px 0 0',
      font: 'var(--type-callout)',
      color: 'var(--text-muted)'
    }
  }, subtitle) : null);
}
Object.assign(__ds_scope, { NavBar });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/navigation/NavBar.jsx", error: String((e && e.message) || e) }); }

// components/navigation/TabBar.jsx
try { (() => {
const DEFAULT_TABS = [{
  id: 'insights',
  label: 'Insights',
  icon: 'chart-no-axes-column'
}, {
  id: 'groceries',
  label: 'Groceries',
  icon: 'shopping-basket'
}, {
  id: 'settings',
  label: 'Settings',
  icon: 'settings'
}];

// Three tabs: Insights (home), Groceries, Settings. Translucent cream with blur, fixed to the bottom.
function TabBar({
  tabs = DEFAULT_TABS,
  value = 'insights',
  onChange,
  style
}) {
  return /*#__PURE__*/React.createElement("nav", {
    style: Object.assign({
      display: 'flex',
      justifyContent: 'space-around',
      alignItems: 'flex-start',
      height: 'var(--tabbar-h)',
      paddingTop: 8,
      background: 'color-mix(in oklab, var(--bg-app) 82%, transparent)',
      backdropFilter: 'blur(20px) saturate(1.6)',
      WebkitBackdropFilter: 'blur(20px) saturate(1.6)',
      borderTop: '1px solid var(--border-hairline)'
    }, style)
  }, tabs.map(t => {
    const on = t.id === value;
    return /*#__PURE__*/React.createElement("button", {
      key: t.id,
      type: "button",
      "aria-current": on ? 'page' : undefined,
      onClick: () => onChange && onChange(t.id),
      style: {
        flex: 1,
        display: 'flex',
        flexDirection: 'column',
        alignItems: 'center',
        gap: 3,
        minHeight: 50,
        border: 'none',
        background: 'transparent',
        cursor: 'pointer',
        color: on ? 'var(--brand)' : 'var(--text-faint)'
      }
    }, /*#__PURE__*/React.createElement("span", {
      style: {
        width: 56,
        height: 30,
        borderRadius: 15,
        display: 'flex',
        alignItems: 'center',
        justifyContent: 'center',
        background: on ? 'var(--brand-soft-strong)' : 'transparent',
        transition: 'background var(--dur-base)'
      }
    }, /*#__PURE__*/React.createElement(__ds_scope.Icon, {
      name: t.icon,
      size: 24,
      strokeWidth: on ? 2.5 : 2
    })), /*#__PURE__*/React.createElement("span", {
      style: {
        font: (on ? '700' : '600') + ' var(--size-tab)/16px var(--font-text)'
      }
    }, t.label));
  }));
}
Object.assign(__ds_scope, { TabBar });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/navigation/TabBar.jsx", error: String((e && e.message) || e) }); }

// components/verdict/InsightRow.jsx
try { (() => {
// One plain-sentence finding from the user's own lists. Children may include <b> for the key fact.
function InsightRow({
  icon = 'sparkles',
  children,
  style
}) {
  return /*#__PURE__*/React.createElement("div", {
    style: Object.assign({
      display: 'flex',
      alignItems: 'flex-start',
      gap: 14,
      padding: '14px var(--row-padding-x)'
    }, style)
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      width: 36,
      height: 36,
      borderRadius: '50%',
      background: 'var(--saving-soft)',
      color: 'var(--saving)',
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center',
      flexShrink: 0
    }
  }, /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: icon,
    size: 19,
    strokeWidth: 2.25
  })), /*#__PURE__*/React.createElement("p", {
    style: {
      margin: 0,
      paddingTop: 5,
      font: 'var(--type-body)',
      color: 'var(--text-strong)',
      textWrap: 'pretty'
    }
  }, children));
}
Object.assign(__ds_scope, { InsightRow });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/verdict/InsightRow.jsx", error: String((e && e.message) || e) }); }

// components/verdict/SavingsHero.jsx
try { (() => {
// Insights hero: "Saved this month" with the euro amount. Only counts verdicts the user marked Done.
function SavingsHero({
  label = 'Saved this month',
  amount = 0,
  caption,
  style
}) {
  return /*#__PURE__*/React.createElement("section", {
    style: Object.assign({
      position: 'relative',
      clipPath: 'inset(0 round var(--radius-xl))',
      borderRadius: 'var(--radius-xl)',
      background: 'var(--leaf-700)',
      color: '#fff',
      padding: '22px 22px 24px',
      display: 'flex',
      flexDirection: 'column',
      gap: 6
    }, style)
  }, /*#__PURE__*/React.createElement("span", {
    "aria-hidden": "true",
    style: {
      position: 'absolute',
      right: -34,
      bottom: -64,
      width: 120,
      height: 120,
      borderRadius: '50%',
      background: 'var(--apricot-500)'
    }
  }), /*#__PURE__*/React.createElement("span", {
    style: {
      position: 'relative',
      font: '700 15px/20px var(--font-text)',
      letterSpacing: 'var(--tracking-caps)',
      textTransform: 'uppercase',
      color: 'var(--leaf-100)'
    }
  }, label), /*#__PURE__*/React.createElement("span", {
    style: {
      position: 'relative',
      font: '800 56px/60px var(--font-display)',
      letterSpacing: '-0.03em',
      fontVariantNumeric: 'tabular-nums'
    }
  }, __ds_scope.formatEuro(amount)), caption ? /*#__PURE__*/React.createElement("span", {
    style: {
      position: 'relative',
      font: 'var(--type-callout)',
      color: 'var(--leaf-50)',
      textWrap: 'pretty'
    }
  }, caption) : null);
}
Object.assign(__ds_scope, { SavingsHero });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/verdict/SavingsHero.jsx", error: String((e && e.message) || e) }); }

// components/verdict/StoreRow.jsx
try { (() => {
// Compare-per-store row. Chain names are text only: never logos or chain colours.
function StoreRow({
  name,
  matched,
  distance,
  total,
  partial = false,
  isVerdict = false,
  isUsual = false,
  noPrices = false,
  note,
  onClick,
  style
}) {
  const Tag = onClick ? 'button' : 'div';
  return /*#__PURE__*/React.createElement(Tag, {
    type: onClick ? 'button' : undefined,
    onClick: onClick,
    style: Object.assign({
      display: 'flex',
      alignItems: 'center',
      gap: 12,
      width: '100%',
      minHeight: 68,
      padding: '12px var(--row-padding-x)',
      border: 'none',
      background: isVerdict ? 'var(--brand-soft)' : 'transparent',
      textAlign: 'left',
      font: 'inherit',
      cursor: onClick ? 'pointer' : 'default'
    }, style)
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      flex: 1,
      minWidth: 0
    }
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      display: 'flex',
      alignItems: 'center',
      gap: 8,
      flexWrap: 'wrap'
    }
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      font: '700 18px/24px var(--font-text)',
      color: noPrices ? 'var(--text-muted)' : 'var(--text-strong)'
    }
  }, name), isVerdict ? /*#__PURE__*/React.createElement(__ds_scope.Pill, {
    tone: "yes",
    size: "sm"
  }, "verdict") : null, isUsual ? /*#__PURE__*/React.createElement(__ds_scope.Pill, {
    tone: "outline",
    size: "sm"
  }, "usual") : null), /*#__PURE__*/React.createElement("span", {
    style: {
      display: 'block',
      font: 'var(--type-footnote)',
      color: 'var(--text-muted)'
    }
  }, noPrices ? note || 'No prices available' : [matched, note, distance].filter(Boolean).join(' \u00B7 '))), /*#__PURE__*/React.createElement("span", {
    style: {
      font: (isVerdict ? '800' : '600') + ' 18px/24px var(--font-text)',
      color: noPrices ? 'var(--text-faint)' : 'var(--text-strong)',
      fontVariantNumeric: 'tabular-nums'
    }
  }, noPrices ? '\u2014' : __ds_scope.formatEuro(total) + (partial ? '*' : '')));
}
Object.assign(__ds_scope, { StoreRow });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/verdict/StoreRow.jsx", error: String((e && e.message) || e) }); }

// components/verdict/StrategyRow.jsx
try { (() => {
// One of the three strategies under a verdict: single store, usual store, best split.
function StrategyRow({
  label,
  total,
  extra,
  tag,
  recommended = false,
  style
}) {
  return /*#__PURE__*/React.createElement("div", {
    style: Object.assign({
      display: 'flex',
      alignItems: 'center',
      gap: 12,
      minHeight: 'var(--row-min-h)',
      padding: '10px var(--row-padding-x)'
    }, style)
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      width: 24,
      color: 'var(--brand)',
      flexShrink: 0
    }
  }, recommended ? /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: "circle-check",
    size: 24,
    strokeWidth: 2.25
  }) : null), /*#__PURE__*/React.createElement("span", {
    style: {
      flex: 1,
      minWidth: 0,
      font: 'var(--type-body)',
      fontWeight: recommended ? 700 : 500,
      color: 'var(--text-strong)'
    }
  }, label, tag ? /*#__PURE__*/React.createElement("span", {
    style: {
      font: 'var(--type-footnote)',
      color: 'var(--text-muted)',
      marginLeft: 6
    }
  }, "(", tag, ")") : null), /*#__PURE__*/React.createElement("span", {
    style: {
      textAlign: 'right'
    }
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      display: 'block',
      font: (recommended ? '800' : '600') + ' 18px/24px var(--font-text)',
      color: 'var(--text-strong)',
      fontVariantNumeric: 'tabular-nums'
    }
  }, __ds_scope.formatEuro(total)), extra ? /*#__PURE__*/React.createElement("span", {
    style: {
      display: 'block',
      font: 'var(--type-footnote)',
      color: 'var(--text-muted)'
    }
  }, extra) : null));
}
Object.assign(__ds_scope, { StrategyRow });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/verdict/StrategyRow.jsx", error: String((e && e.message) || e) }); }

// components/verdict/VerdictCard.jsx
try { (() => {
// The screen the app exists for. "Worth it." and "Not worth it." carry the same size, weight and border.
function VerdictCard({
  verdict = 'yes',
  title,
  instruction,
  detail,
  style
}) {
  const yes = verdict === 'yes';
  return /*#__PURE__*/React.createElement("section", {
    "aria-live": "polite",
    style: Object.assign({
      borderRadius: 'var(--radius-xl)',
      border: 'var(--border-w-verdict) solid ' + (yes ? 'var(--verdict-yes-border)' : 'var(--verdict-no-border)'),
      background: yes ? 'var(--verdict-yes-bg)' : 'var(--verdict-no-bg)',
      padding: '22px 22px 24px',
      display: 'flex',
      flexDirection: 'column',
      gap: 10
    }, style)
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      width: 44,
      height: 44,
      borderRadius: '50%',
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center',
      background: yes ? 'var(--brand)' : 'var(--surface-inverse)',
      color: yes ? 'var(--text-on-brand)' : 'var(--text-on-inverse)'
    }
  }, /*#__PURE__*/React.createElement(__ds_scope.Icon, {
    name: yes ? 'check' : 'house',
    size: 24,
    strokeWidth: 2.75
  })), /*#__PURE__*/React.createElement("h2", {
    style: {
      margin: 0,
      font: 'var(--type-verdict)',
      letterSpacing: 'var(--tracking-display)',
      color: yes ? 'var(--verdict-yes-fg)' : 'var(--verdict-no-fg)'
    }
  }, title || (yes ? 'Worth it.' : 'Not worth it.')), instruction ? /*#__PURE__*/React.createElement("p", {
    style: {
      margin: 0,
      font: '600 22px/28px var(--font-text)',
      color: 'var(--text-strong)',
      textWrap: 'pretty'
    }
  }, instruction) : null, detail ? /*#__PURE__*/React.createElement("p", {
    style: {
      margin: 0,
      font: 'var(--type-callout)',
      color: 'var(--text-body)',
      textWrap: 'pretty'
    }
  }, detail) : null);
}
Object.assign(__ds_scope, { VerdictCard });
})(); } catch (e) { __ds_ns.__errors.push({ path: "components/verdict/VerdictCard.jsx", error: String((e && e.message) || e) }); }

// ui_kits/ios/App.jsx
try { (() => {
function LoontApp() {
  const saved = JSON.parse(localStorage.getItem('loont-kit') || 'null');
  const [stack, setStack] = React.useState(saved ? saved.stack : ['setup']);
  const [tabRoot, setTabRoot] = React.useState(saved ? saved.tabRoot : 'insights');
  const [listId, setListId] = React.useState(saved ? saved.listId : 'weekly');
  const [buyStore, setBuyStore] = React.useState('Dirk');
  const [threshold, setThreshold] = React.useState(3);
  const [money, setMoney] = React.useState({
    saved: 23.4,
    allTime: 41.15,
    followed: 4
  });
  React.useEffect(() => {
    localStorage.setItem('loont-kit', JSON.stringify({
      stack,
      tabRoot,
      listId
    }));
  }, [stack, tabRoot, listId]);
  const push = s => setStack(st => st.concat(s));
  const app = {
    listId,
    buyStore,
    threshold,
    setThreshold,
    usual: 'Jumbo',
    saved: money.saved,
    allTime: money.allTime,
    followed: money.followed,
    verdictFor: id => id === 'monthly' ? 'no' : 4.1 >= threshold ? 'yes' : 'no',
    finishSetup: () => {
      setTabRoot('insights');
      setStack(['insights']);
    },
    tab: t => {
      setTabRoot(t);
      setStack([t]);
    },
    back: () => setStack(st => st.length > 1 ? st.slice(0, -1) : st),
    openList: id => {
      setListId(id === 'last' ? 'weekly' : id);
      if (tabRoot !== 'groceries') {
        setTabRoot('groceries');
        setStack(['groceries', 'list']);
      } else push('list');
    },
    openVerdict: id => {
      setListId(id);
      if (stack[stack.length - 1] === 'list') push('verdict');else {
        setTabRoot('groceries');
        setStack(['groceries', 'list', 'verdict']);
      }
    },
    openBuy: s => {
      setBuyStore(s);
      push('buy');
    },
    openCompare: () => push('compare'),
    openItem: () => push('item'),
    done: counts => {
      if (counts) setMoney(m => ({
        saved: m.saved + 4.1,
        allTime: m.allTime + 4.1,
        followed: m.followed + 1
      }));
      setTabRoot('insights');
      setStack(['insights']);
    },
    restart: () => setStack(['setup'])
  };
  const top = stack[stack.length - 1];
  const SCREENS = {
    setup: SetupScreen,
    insights: InsightsScreen,
    groceries: GroceriesScreen,
    settings: SettingsScreen,
    list: ListScreen,
    verdict: VerdictScreen,
    buy: BuyScreen,
    compare: CompareScreen,
    item: ItemScreen
  };
  const S = SCREENS[top] || InsightsScreen;
  return /*#__PURE__*/React.createElement(S, {
    key: top + listId + buyStore,
    app: app
  });
}
window.LoontApp = LoontApp;
})(); } catch (e) { __ds_ns.__errors.push({ path: "ui_kits/ios/App.jsx", error: String((e && e.message) || e) }); }

// ui_kits/ios/BuyScreen.jsx
try { (() => {
function BuyScreen({
  app
}) {
  const {
    NavBar,
    GroupedSection,
    ListRow,
    Button,
    CheckRow,
    Pill
  } = window.LoontDesignSystem_9ff2fe;
  const s = app.buyStore;
  const isDirk = s === 'Dirk';
  const [checklist, setChecklist] = React.useState(false);
  const [ticks, setTicks] = React.useState({
    milk: true
  });
  const items = window.LOONT_DATA.items;
  const done = Object.values(ticks).filter(Boolean).length;
  if (checklist) {
    return /*#__PURE__*/React.createElement(Screen, {
      nav: /*#__PURE__*/React.createElement(NavBar, {
        variant: "inline",
        title: "Checklist",
        backLabel: 'Buy at ' + s,
        onBack: () => setChecklist(false),
        trailing: /*#__PURE__*/React.createElement(Pill, {
          size: "sm",
          tone: "brand"
        }, done, " of ", items.length)
      }),
      footer: /*#__PURE__*/React.createElement(Button, {
        block: true,
        variant: "tonal",
        onClick: () => setChecklist(false)
      }, "Back to Buy")
    }, /*#__PURE__*/React.createElement(GroupedSection, {
      footer: "Works without reception."
    }, items.map(i => /*#__PURE__*/React.createElement(CheckRow, {
      key: i.id,
      label: i.name,
      detail: i.qty + ' ' + i.unit,
      checked: !!ticks[i.id],
      onChange: v => setTicks(Object.assign({}, ticks, {
        [i.id]: v
      }))
    }))));
  }
  return /*#__PURE__*/React.createElement(Screen, {
    nav: /*#__PURE__*/React.createElement(NavBar, {
      variant: "inline",
      title: 'Buy at ' + s,
      backLabel: "Verdict",
      onBack: app.back
    }),
    footer: /*#__PURE__*/React.createElement(React.Fragment, null, /*#__PURE__*/React.createElement(Button, {
      block: true,
      icon: "check",
      onClick: () => app.done(isDirk)
    }, 'Done, I bought at ' + s), /*#__PURE__*/React.createElement(FootNote, null, isDirk ? 'Counts € 4.10 in Insights' : 'Does not count as a saving in Insights'))
  }, /*#__PURE__*/React.createElement(Muted, null, "Weekly groceries \xB7 18 items", isDirk ? ' · you save € 4.10 compared with Jumbo' : ''), /*#__PURE__*/React.createElement(GroupedSection, {
    header: "In the store",
    footer: "Tick items off in the aisle; works without reception."
  }, /*#__PURE__*/React.createElement(ListRow, {
    leading: "store",
    title: isDirk ? 'Dirk Ferdinand Bolstraat 1' : 'Jumbo Ceintuurbaan 120',
    subtitle: (isDirk ? '1.9 km' : '1.1 km') + ' · open until 21:00',
    accessory: "none"
  }), /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'grid',
      gap: 10,
      padding: '4px 16px 16px'
    }
  }, /*#__PURE__*/React.createElement(Button, {
    variant: "secondary",
    size: "md",
    icon: "map-pin"
  }, "Open in Maps"), /*#__PURE__*/React.createElement(Button, {
    size: "md",
    icon: "list-checks",
    onClick: () => setChecklist(true)
  }, "Start checklist"))), /*#__PURE__*/React.createElement(GroupedSection, {
    header: "Online",
    footer: isDirk ? 'Opens Dirk’s own shop; you pay there. Chicken breast and eggs are not sold online at Dirk: buy those in store.' : 'Opens Jumbo’s own shop; you pay there.'
  }, /*#__PURE__*/React.createElement(ListRow, {
    leading: "globe",
    title: isDirk ? 'dirk.nl' : 'jumbo.com',
    subtitle: (isDirk ? '16 of 18' : '18 of 18') + ' items available online · delivery or pick-up',
    accessory: "none"
  }), /*#__PURE__*/React.createElement("div", {
    style: {
      padding: '4px 16px 16px'
    }
  }, /*#__PURE__*/React.createElement(Button, {
    variant: "tonal",
    size: "md",
    block: true,
    trailingIcon: "external-link"
  }, 'Open ' + (isDirk ? 'dirk.nl' : 'jumbo.com') + ' with my list'))), /*#__PURE__*/React.createElement(Muted, {
    style: {
      font: 'var(--type-footnote)',
      padding: '0 4px'
    }
  }, "Loont never takes a payment or stores a card."));
}
window.BuyScreen = BuyScreen;
})(); } catch (e) { __ds_ns.__errors.push({ path: "ui_kits/ios/BuyScreen.jsx", error: String((e && e.message) || e) }); }

// ui_kits/ios/CompareScreen.jsx
try { (() => {
function CompareScreen({
  app
}) {
  const {
    NavBar,
    StoreBars,
    Segmented,
    Button
  } = window.LoontDesignSystem_9ff2fe;
  const [mode, setMode] = React.useState('all');
  const stores = window.LOONT_DATA.stores.filter(s => mode === 'all' || !s.partial && !s.noPrices);
  return /*#__PURE__*/React.createElement(Screen, {
    nav: /*#__PURE__*/React.createElement(NavBar, {
      variant: "inline",
      title: "Per store",
      backLabel: "Verdict",
      onBack: app.back,
      trailing: /*#__PURE__*/React.createElement("span", {
        style: {
          font: 'var(--type-footnote)',
          color: 'var(--text-muted)'
        }
      }, "18 items")
    })
  }, /*#__PURE__*/React.createElement(Segmented, {
    options: [{
      value: 'all',
      label: 'All totals'
    }, {
      value: 'full',
      label: 'Full totals only'
    }],
    value: mode,
    onChange: setMode
  }), /*#__PURE__*/React.createElement(ChartCard, {
    caption: "* incomplete: not every item comparable. Prices from today 06:10; Plus from yesterday."
  }, /*#__PURE__*/React.createElement(StoreBars, {
    usual: "Jumbo",
    baseline: 40,
    stores: stores
  })), /*#__PURE__*/React.createElement("div", null, /*#__PURE__*/React.createElement(Button, {
    variant: "secondary",
    size: "sm",
    trailingIcon: "chevron-right",
    onClick: app.openItem
  }, "Per item")));
}
window.CompareScreen = CompareScreen;
})(); } catch (e) { __ds_ns.__errors.push({ path: "ui_kits/ios/CompareScreen.jsx", error: String((e && e.message) || e) }); }

// ui_kits/ios/GroceriesScreen.jsx
try { (() => {
function GroceriesScreen({
  app
}) {
  const {
    NavBar,
    GroupedSection,
    ListRow,
    Pill,
    Button
  } = window.LoontDesignSystem_9ff2fe;
  const pill = l => {
    if (l.verdict === 'reuse') return /*#__PURE__*/React.createElement(Pill, {
      size: "sm"
    }, "Reuse");
    return app.verdictFor(l.id) === 'yes' ? /*#__PURE__*/React.createElement(Pill, {
      tone: "yes",
      size: "sm"
    }, "Worth it: Dirk") : /*#__PURE__*/React.createElement(Pill, {
      tone: "no",
      size: "sm"
    }, "Not worth it");
  };
  return /*#__PURE__*/React.createElement(Screen, {
    tab: "groceries",
    onTab: app.tab,
    nav: /*#__PURE__*/React.createElement(NavBar, {
      title: "Groceries",
      trailing: /*#__PURE__*/React.createElement(Button, {
        size: "sm",
        icon: "plus",
        onClick: () => app.openList('weekly')
      }, "New list")
    })
  }, /*#__PURE__*/React.createElement(GroupedSection, {
    footer: "Tap a list to edit it, then ask \u201CIs it worth it?\u201D."
  }, window.LOONT_DATA.lists.map(l => /*#__PURE__*/React.createElement(ListRow, {
    key: l.id,
    title: l.name,
    subtitle: l.count + ' items' + (l.when ? ' · ' + l.when : ''),
    trailing: pill(l),
    onClick: () => app.openList(l.id)
  }))));
}
window.GroceriesScreen = GroceriesScreen;
})(); } catch (e) { __ds_ns.__errors.push({ path: "ui_kits/ios/GroceriesScreen.jsx", error: String((e && e.message) || e) }); }

// ui_kits/ios/InsightsScreen.jsx
try { (() => {
function InsightsScreen({
  app
}) {
  const {
    SavingsBars,
    WeekStrip,
    NavBar,
    SavingsHero,
    GroupedSection,
    InsightRow,
    ListRow,
    Pill,
    PriceAge
  } = window.LoontDesignSystem_9ff2fe;
  const formatEuro = window.formatEuro;
  const latest = app.verdictFor('weekly');
  return /*#__PURE__*/React.createElement(Screen, {
    tab: "insights",
    onTab: app.tab,
    nav: /*#__PURE__*/React.createElement(NavBar, {
      title: "Insights"
    })
  }, /*#__PURE__*/React.createElement(SavingsHero, {
    amount: app.saved,
    caption: app.followed + ' verdicts followed · compared with Jumbo, your usual store'
  }), /*#__PURE__*/React.createElement(ChartCard, {
    title: "Saved per verdict this month",
    caption: "Counts only verdicts you marked Done on the Buy screen."
  }, /*#__PURE__*/React.createElement(SavingsBars, {
    height: 90,
    data: app.followed > 4 ? window.LOONT_DATA.savedPerVerdict.concat([{
      label: 'Today',
      value: 4.1
    }]) : window.LOONT_DATA.savedPerVerdict
  })), /*#__PURE__*/React.createElement(ChartCard, {
    title: "Cheapest for your weekly shop",
    caption: "Green: another store beat Jumbo, your usual store, that week."
  }, /*#__PURE__*/React.createElement(WeekStrip, {
    usual: "Jumbo",
    weeks: window.LOONT_DATA.weeklyCheapest
  })), /*#__PURE__*/React.createElement(GroupedSection, {
    header: "What your lists say"
  }, /*#__PURE__*/React.createElement(InsightRow, {
    icon: "store"
  }, /*#__PURE__*/React.createElement("b", null, "Dirk"), " was cheapest for your weekly shop 3 of the last 4 weeks."), /*#__PURE__*/React.createElement(InsightRow, {
    icon: "badge-check"
  }, /*#__PURE__*/React.createElement("b", null, "Jumbo"), ", your usual store, is cheapest for 2 of your 18 regulars."), /*#__PURE__*/React.createElement(InsightRow, {
    icon: "tag"
  }, "Peanut butter is ", /*#__PURE__*/React.createElement("b", null, formatEuro(0.4), " cheaper"), " at Dirk than at Jumbo this week.")), /*#__PURE__*/React.createElement(GroupedSection, null, /*#__PURE__*/React.createElement(ListRow, {
    title: "Latest verdict \xB7 Weekly groceries",
    subtitle: "today",
    trailing: latest === 'yes' ? /*#__PURE__*/React.createElement(Pill, {
      tone: "yes",
      size: "sm"
    }, "Worth it: Dirk") : /*#__PURE__*/React.createElement(Pill, {
      tone: "no",
      size: "sm"
    }, "Not worth it"),
    onClick: () => app.openVerdict('weekly')
  }), /*#__PURE__*/React.createElement(ListRow, {
    title: "All followed verdicts",
    subtitle: 'since September ' + formatEuro(app.allTime),
    onClick: () => {}
  })), /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      flexWrap: 'wrap',
      gap: 8,
      alignItems: 'center',
      padding: '0 4px'
    }
  }, /*#__PURE__*/React.createElement(PriceAge, {
    label: "Prices from",
    day: "today",
    time: "06:10"
  }), /*#__PURE__*/React.createElement("span", {
    style: {
      font: 'var(--type-footnote)',
      color: 'var(--text-muted)'
    }
  }, "\xB7 Lidl: no prices")));
}
window.InsightsScreen = InsightsScreen;
})(); } catch (e) { __ds_ns.__errors.push({ path: "ui_kits/ios/InsightsScreen.jsx", error: String((e && e.message) || e) }); }

// ui_kits/ios/ItemScreen.jsx
try { (() => {
function ItemScreen({
  app
}) {
  const {
    NavBar,
    GroupedSection,
    ListRow,
    Switch,
    Pill,
    Button
  } = window.LoontDesignSystem_9ff2fe;
  const formatEuro = window.formatEuro;
  const [locked, setLocked] = React.useState(true);
  const tierPill = m => m.tier === 'exact' ? /*#__PURE__*/React.createElement(Pill, {
    size: "sm",
    tone: "brand"
  }, "exact") : m.tier === 'substitute' ? /*#__PURE__*/React.createElement(Pill, {
    size: "sm",
    tone: "info"
  }, "substitute") : /*#__PURE__*/React.createElement(Pill, {
    size: "sm",
    tone: "danger"
  }, "not found");
  return /*#__PURE__*/React.createElement(Screen, {
    nav: /*#__PURE__*/React.createElement(NavBar, {
      variant: "inline",
      title: "Peanut butter 350 g",
      backLabel: "Back",
      onBack: app.back
    }),
    footer: /*#__PURE__*/React.createElement("div", {
      style: {
        display: 'flex',
        gap: 10
      }
    }, /*#__PURE__*/React.createElement(Button, {
      variant: "secondary",
      size: "md",
      style: {
        flex: 1
      }
    }, "Choose another product"), /*#__PURE__*/React.createElement(Button, {
      variant: "danger",
      size: "md",
      icon: "trash-2"
    }, "Remove"))
  }, /*#__PURE__*/React.createElement(GroupedSection, {
    footer: "With the lock on, substitutes are left out of every total."
  }, /*#__PURE__*/React.createElement(ListRow, {
    leading: "lock",
    title: "This brand only (Calv\xE9)",
    accessory: "none",
    trailing: /*#__PURE__*/React.createElement(Switch, {
      checked: locked,
      onChange: setLocked,
      label: "This brand only"
    })
  })), /*#__PURE__*/React.createElement(GroupedSection, {
    header: "Match per store",
    footer: "Confidence: high at Jumbo, Dirk, AH (same barcode). Prices from today 06:10."
  }, window.LOONT_DATA.pbMatches.map(m => {
    const excluded = m.tier === 'substitute' && locked;
    return /*#__PURE__*/React.createElement(ListRow, {
      key: m.chain,
      title: m.chain,
      accessory: "none",
      disabled: m.tier === 'not found',
      subtitle: /*#__PURE__*/React.createElement("span", {
        style: {
          display: 'flex',
          flexWrap: 'wrap',
          gap: 6,
          alignItems: 'center',
          marginTop: 3
        }
      }, m.product, tierPill(m), excluded ? /*#__PURE__*/React.createElement("span", null, "excluded by the brand lock") : null),
      trailing: m.price ? /*#__PURE__*/React.createElement("span", {
        style: {
          textAlign: 'right',
          opacity: excluded ? 0.45 : 1
        }
      }, /*#__PURE__*/React.createElement("span", {
        style: {
          display: 'block',
          font: '700 18px/24px var(--font-text)',
          color: 'var(--text-strong)',
          fontVariantNumeric: 'tabular-nums',
          textDecoration: excluded ? 'line-through' : 'none'
        }
      }, formatEuro(m.price)), m.unit ? /*#__PURE__*/React.createElement("span", {
        style: {
          font: 'var(--type-footnote)',
          color: 'var(--text-muted)'
        }
      }, m.unit) : null) : /*#__PURE__*/React.createElement("span", {
        style: {
          color: 'var(--text-faint)'
        }
      }, "\u2014")
    });
  })));
}
window.ItemScreen = ItemScreen;
})(); } catch (e) { __ds_ns.__errors.push({ path: "ui_kits/ios/ItemScreen.jsx", error: String((e && e.message) || e) }); }

// ui_kits/ios/ListScreen.jsx
try { (() => {
function ListScreen({
  app
}) {
  const {
    NavBar,
    IconButton,
    SearchField,
    GroupedSection,
    ListRow,
    MatchDot,
    QuantityStepper,
    Pill,
    Button,
    Sheet
  } = window.LoontDesignSystem_9ff2fe;
  const list = window.LOONT_DATA.lists.find(l => l.id === app.listId) || window.LOONT_DATA.lists[0];
  const [items, setItems] = React.useState(window.LOONT_DATA.items);
  const [q, setQ] = React.useState('');
  const [edit, setEdit] = React.useState(null);
  const cur = items.find(i => i.id === edit);
  const setQty = (id, v) => setItems(items.map(i => i.id === id ? Object.assign({}, i, {
    qty: v
  }) : i));
  return /*#__PURE__*/React.createElement(Screen, {
    nav: /*#__PURE__*/React.createElement(NavBar, {
      variant: "inline",
      title: list.name,
      backLabel: "Groceries",
      onBack: app.back,
      trailing: /*#__PURE__*/React.createElement(IconButton, {
        icon: "share",
        label: "Share list",
        size: 44
      })
    }),
    footer: /*#__PURE__*/React.createElement(Button, {
      block: true,
      onClick: () => app.openVerdict(list.id)
    }, "Is it worth it?")
  }, /*#__PURE__*/React.createElement(SearchField, {
    value: q,
    onChange: setQ,
    onScan: () => {}
  }), /*#__PURE__*/React.createElement(GroupedSection, {
    footer: "18 items \xB7 16 comparable \xB7 1 substitute \xB7 1 not"
  }, items.filter(i => !q || i.name.toLowerCase().includes(q.toLowerCase())).map(i => /*#__PURE__*/React.createElement(ListRow, {
    key: i.id,
    leading: /*#__PURE__*/React.createElement(MatchDot, {
      match: i.match
    }),
    title: i.name,
    subtitle: i.locked ? /*#__PURE__*/React.createElement("span", {
      style: {
        display: 'inline-flex',
        marginTop: 4
      }
    }, /*#__PURE__*/React.createElement(Pill, {
      size: "sm",
      icon: "lock"
    }, "brand locked")) : i.nl,
    trailing: /*#__PURE__*/React.createElement("span", {
      style: {
        font: '700 17px/22px var(--font-text)',
        color: 'var(--text-strong)',
        padding: '6px 12px',
        borderRadius: 999,
        background: 'var(--surface-sunken)',
        fontVariantNumeric: 'tabular-nums'
      }
    }, i.qty, " ", i.unit),
    accessory: "none",
    onClick: () => i.id === 'pb' ? app.openItem() : setEdit(i.id)
  }))), /*#__PURE__*/React.createElement(Sheet, {
    open: !!cur,
    title: cur ? cur.name : '',
    onClose: () => setEdit(null)
  }, cur ? /*#__PURE__*/React.createElement(React.Fragment, null, /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      justifyContent: 'space-between',
      alignItems: 'center'
    }
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      font: 'var(--type-body)',
      color: 'var(--text-strong)'
    }
  }, "Quantity"), /*#__PURE__*/React.createElement(QuantityStepper, {
    value: cur.qty,
    unit: cur.unit,
    step: cur.step || 1,
    min: 0,
    onChange: v => setQty(cur.id, v)
  })), /*#__PURE__*/React.createElement(Button, {
    block: true,
    onClick: () => setEdit(null)
  }, "Done")) : null));
}
window.ListScreen = ListScreen;
})(); } catch (e) { __ds_ns.__errors.push({ path: "ui_kits/ios/ListScreen.jsx", error: String((e && e.message) || e) }); }

// ui_kits/ios/Screen.jsx
try { (() => {
// Screen shell: status-bar inset, nav, scroll body, sticky footer CTA, optional tab bar.
function Screen({
  nav,
  children,
  footer,
  tab,
  onTab
}) {
  const {
    TabBar
  } = window.LoontDesignSystem_9ff2fe;
  return /*#__PURE__*/React.createElement("div", {
    style: {
      position: 'relative',
      height: '100%',
      display: 'flex',
      flexDirection: 'column',
      background: 'var(--bg-app)',
      fontFamily: 'var(--font-text)'
    }
  }, /*#__PURE__*/React.createElement("div", {
    style: {
      height: 54,
      flexShrink: 0
    }
  }), nav, /*#__PURE__*/React.createElement("div", {
    style: {
      flex: 1,
      overflowY: 'auto',
      padding: '4px var(--screen-margin) ' + (tab ? 110 : 24) + 'px',
      display: 'grid',
      gridTemplateColumns: 'minmax(0,1fr)',
      alignContent: 'start',
      gap: 24
    }
  }, children), footer ? /*#__PURE__*/React.createElement("div", {
    style: {
      flexShrink: 0,
      padding: '12px var(--screen-margin) 34px',
      background: 'var(--bg-app)',
      borderTop: '1px solid var(--border-hairline)',
      display: 'flex',
      flexDirection: 'column',
      gap: 8
    }
  }, footer) : null, tab ? /*#__PURE__*/React.createElement(TabBar, {
    value: tab,
    onChange: onTab,
    style: {
      position: 'absolute',
      left: 0,
      right: 0,
      bottom: 0,
      zIndex: 10
    }
  }) : null);
}
function FootNote({
  children
}) {
  return /*#__PURE__*/React.createElement("p", {
    style: {
      margin: 0,
      textAlign: 'center',
      font: 'var(--type-footnote)',
      color: 'var(--text-muted)',
      textWrap: 'pretty'
    }
  }, children);
}
function Muted({
  children,
  style
}) {
  return /*#__PURE__*/React.createElement("p", {
    style: Object.assign({
      margin: 0,
      font: 'var(--type-callout)',
      color: 'var(--text-muted)',
      textWrap: 'pretty'
    }, style)
  }, children);
}
function ChartCard({
  title,
  caption,
  children
}) {
  return /*#__PURE__*/React.createElement("section", {
    style: {
      display: 'flex',
      flexDirection: 'column',
      gap: 8
    }
  }, title ? /*#__PURE__*/React.createElement("h3", {
    style: {
      margin: '0 16px',
      font: '700 14px/20px var(--font-text)',
      letterSpacing: 'var(--tracking-caps)',
      textTransform: 'uppercase',
      color: 'var(--text-muted)'
    }
  }, title) : null, /*#__PURE__*/React.createElement("div", {
    style: {
      background: 'var(--surface-card)',
      borderRadius: 'var(--radius-lg)',
      boxShadow: 'var(--shadow-card)',
      padding: '18px 16px'
    }
  }, children), caption ? /*#__PURE__*/React.createElement("p", {
    style: {
      margin: '0 16px',
      font: 'var(--type-footnote)',
      color: 'var(--text-muted)',
      textWrap: 'pretty'
    }
  }, caption) : null);
}
Object.assign(window, {
  Screen,
  FootNote,
  Muted,
  ChartCard
});
})(); } catch (e) { __ds_ns.__errors.push({ path: "ui_kits/ios/Screen.jsx", error: String((e && e.message) || e) }); }

// ui_kits/ios/SettingsScreen.jsx
try { (() => {
function SettingsScreen({
  app
}) {
  const {
    NavBar,
    GroupedSection,
    ListRow,
    QuantityStepper
  } = window.LoontDesignSystem_9ff2fe;
  const [maxStores, setMaxStores] = React.useState(2);
  return /*#__PURE__*/React.createElement(Screen, {
    tab: "settings",
    onTab: app.tab,
    nav: /*#__PURE__*/React.createElement(NavBar, {
      title: "Settings"
    })
  }, /*#__PURE__*/React.createElement(GroupedSection, {
    header: "Stores"
  }, /*#__PURE__*/React.createElement(ListRow, {
    leading: "store",
    title: "Usual store",
    value: app.usual,
    onClick: () => {}
  }), /*#__PURE__*/React.createElement(ListRow, {
    leading: "locate-fixed",
    title: "Where you leave from",
    value: "Current location",
    onClick: () => {}
  }), /*#__PURE__*/React.createElement(ListRow, {
    leading: "house",
    title: "Home address",
    value: "Keizersgracht 1",
    onClick: () => {}
  }), /*#__PURE__*/React.createElement(ListRow, {
    leading: "map-pin",
    title: "Stores near you",
    value: "5 found",
    onClick: () => {}
  })), /*#__PURE__*/React.createElement(GroupedSection, {
    header: "When a trip is worth it",
    footer: "A different store only wins when it saves at least this much."
  }, /*#__PURE__*/React.createElement(ListRow, {
    leading: "euro",
    leadingTone: "saving",
    title: "Worth it from",
    accessory: "none",
    trailing: /*#__PURE__*/React.createElement(QuantityStepper, {
      value: app.threshold,
      prefix: "\u20AC",
      unit: "",
      min: 1,
      max: 10,
      step: 1,
      onChange: app.setThreshold
    })
  }), /*#__PURE__*/React.createElement(ListRow, {
    leading: "route",
    leadingTone: "saving",
    title: "Max stores per trip",
    accessory: "none",
    trailing: /*#__PURE__*/React.createElement(QuantityStepper, {
      value: maxStores,
      unit: "",
      min: 1,
      max: 3,
      onChange: setMaxStores
    })
  })), /*#__PURE__*/React.createElement(GroupedSection, {
    header: "App"
  }, /*#__PURE__*/React.createElement(ListRow, {
    leading: "languages",
    leadingTone: "neutral",
    title: "Language",
    value: "English \xB7 Dutch coming",
    onClick: () => {}
  }), /*#__PURE__*/React.createElement(ListRow, {
    leading: "credit-card",
    leadingTone: "neutral",
    title: "Loyalty cards (later)",
    accessory: "none",
    disabled: true
  }), /*#__PURE__*/React.createElement(ListRow, {
    leading: "info",
    leadingTone: "neutral",
    title: "About prices and sources",
    onClick: () => {}
  }), /*#__PURE__*/React.createElement(ListRow, {
    leading: "refresh-cw",
    leadingTone: "neutral",
    title: "Show set-up again",
    onClick: app.restart
  })));
}
window.SettingsScreen = SettingsScreen;
})(); } catch (e) { __ds_ns.__errors.push({ path: "ui_kits/ios/SettingsScreen.jsx", error: String((e && e.message) || e) }); }

// ui_kits/ios/SetupScreen.jsx
try { (() => {
function SetupScreen({
  app
}) {
  const {
    Wordmark,
    GroupedSection,
    ChoiceRow,
    Button,
    ListRow
  } = window.LoontDesignSystem_9ff2fe;
  const [store, setStore] = React.useState('Jumbo');
  const [from, setFrom] = React.useState('current');
  const [more, setMore] = React.useState(false);
  const chains = more ? ['Jumbo', 'Albert Heijn', 'Dirk', 'Plus', 'Aldi', 'Lidl'] : ['Jumbo', 'Albert Heijn'];
  return /*#__PURE__*/React.createElement(Screen, {
    footer: /*#__PURE__*/React.createElement(React.Fragment, null, /*#__PURE__*/React.createElement(Button, {
      block: true,
      onClick: () => app.finishSetup(store)
    }, "Done"), /*#__PURE__*/React.createElement(FootNote, null, "No account needed. Lists stay on your iPhone and in your own iCloud."))
  }, /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      flexDirection: 'column',
      gap: 12,
      paddingTop: 16
    }
  }, /*#__PURE__*/React.createElement(Wordmark, {
    size: 44
  }), /*#__PURE__*/React.createElement("h1", {
    style: {
      margin: 0,
      font: 'var(--type-large-title)',
      letterSpacing: 'var(--tracking-display)',
      color: 'var(--text-strong)'
    }
  }, "Welcome to Loont"), /*#__PURE__*/React.createElement(Muted, {
    style: {
      font: 'var(--type-body)'
    }
  }, "Loont tells you whether another supermarket, or an extra trip, is worth it.")), /*#__PURE__*/React.createElement(GroupedSection, {
    header: "Where do you usually shop?"
  }, chains.map(c => /*#__PURE__*/React.createElement(ChoiceRow, {
    key: c,
    label: c,
    selected: store === c,
    onSelect: () => setStore(c)
  })), !more ? /*#__PURE__*/React.createElement(ListRow, {
    title: "Dirk \xB7 Plus \xB7 Aldi \xB7 Lidl",
    subtitle: "Show more stores",
    onClick: () => setMore(true)
  }) : null), /*#__PURE__*/React.createElement(GroupedSection, {
    header: "Where do you leave from?",
    footer: "Your location stays on your iPhone; it is only used to find stores near you."
  }, /*#__PURE__*/React.createElement(ChoiceRow, {
    icon: "locate-fixed",
    label: "Use my current location",
    detail: "Auto-detected",
    selected: from === 'current',
    onSelect: () => setFrom('current')
  }), /*#__PURE__*/React.createElement(ChoiceRow, {
    icon: "house",
    label: "Home",
    detail: "Keizersgracht 1",
    selected: from === 'home',
    onSelect: () => setFrom('home')
  })));
}
window.SetupScreen = SetupScreen;
})(); } catch (e) { __ds_ns.__errors.push({ path: "ui_kits/ios/SetupScreen.jsx", error: String((e && e.message) || e) }); }

// ui_kits/ios/VerdictScreen.jsx
try { (() => {
function VerdictScreen({
  app
}) {
  const {
    ThresholdMeter,
    NavBar,
    PriceAge,
    VerdictCard,
    GroupedSection,
    StrategyRow,
    Button,
    Notice
  } = window.LoontDesignSystem_9ff2fe;
  const yes = app.verdictFor(app.listId) === 'yes';
  const nav = /*#__PURE__*/React.createElement(NavBar, {
    variant: "inline",
    title: "Verdict",
    backLabel: "List",
    onBack: app.back,
    trailing: /*#__PURE__*/React.createElement(PriceAge, {
      label: "prices",
      day: "",
      time: "06:10"
    })
  });
  if (yes) {
    return /*#__PURE__*/React.createElement(Screen, {
      nav: nav,
      footer: /*#__PURE__*/React.createElement(React.Fragment, null, /*#__PURE__*/React.createElement(Button, {
        block: true,
        icon: "circle-check",
        onClick: () => app.openBuy('Dirk')
      }, "Follow this verdict"), /*#__PURE__*/React.createElement(FootNote, null, "Next: buy in the store or online. Counts in Insights."))
    }, /*#__PURE__*/React.createElement(VerdictCard, {
      verdict: "yes",
      instruction: /*#__PURE__*/React.createElement(React.Fragment, null, "Go to ", /*#__PURE__*/React.createElement("b", null, "Dirk"), " (Ferdinand Bolstraat)."),
      detail: /*#__PURE__*/React.createElement(React.Fragment, null, "You save ", /*#__PURE__*/React.createElement("b", null, "\u20AC 4.10"), " compared with Jumbo, your usual store. 1.9 km from you.")
    }), /*#__PURE__*/React.createElement(ChartCard, null, /*#__PURE__*/React.createElement(ThresholdMeter, {
      saving: 4.1,
      threshold: app.threshold,
      store: "Dirk"
    })), /*#__PURE__*/React.createElement(Muted, null, /*#__PURE__*/React.createElement("b", {
      style: {
        color: 'var(--text-strong)'
      }
    }, "Why:"), " 16 of 18 items are cheaper, chicken breast is not comparable there, and Dirk is 0.8 km further than Jumbo."), /*#__PURE__*/React.createElement(GroupedSection, {
      footer: 'Splitting saves another € 1.30, under your € ' + app.threshold.toFixed(0) + ' threshold. Lidl: no prices.'
    }, /*#__PURE__*/React.createElement(StrategyRow, {
      label: "Everything at Dirk",
      total: 54.2,
      recommended: true
    }), /*#__PURE__*/React.createElement(StrategyRow, {
      label: "Everything at Jumbo",
      tag: "usual",
      total: 58.3
    }), /*#__PURE__*/React.createElement(StrategyRow, {
      label: "Dirk + Aldi, 2 stores",
      total: 52.9,
      extra: "+ 2.1 km"
    })), /*#__PURE__*/React.createElement("div", {
      style: {
        display: 'flex',
        gap: 8
      }
    }, /*#__PURE__*/React.createElement(Button, {
      variant: "secondary",
      size: "sm",
      trailingIcon: "chevron-right",
      onClick: app.openCompare
    }, "Compare per store"), /*#__PURE__*/React.createElement(Button, {
      variant: "plain",
      size: "sm",
      onClick: () => app.tab('settings')
    }, "Settings")));
  }
  return /*#__PURE__*/React.createElement(Screen, {
    nav: nav,
    footer: /*#__PURE__*/React.createElement(React.Fragment, null, /*#__PURE__*/React.createElement(Button, {
      block: true,
      variant: "secondary",
      trailingIcon: "chevron-right",
      onClick: () => app.openBuy('Jumbo')
    }, "Buy at Jumbo"), /*#__PURE__*/React.createElement(FootNote, null, "Does not count as a saving in Insights"))
  }, /*#__PURE__*/React.createElement(VerdictCard, {
    verdict: "no",
    instruction: /*#__PURE__*/React.createElement(React.Fragment, null, "Stay with ", /*#__PURE__*/React.createElement("b", null, "Jumbo"), "."),
    detail: app.listId === 'weekly' ? 'The cheapest other store (Dirk) is € 4.10 less, under your € ' + app.threshold.toFixed(0) + ' threshold, and 0.8 km further.' : 'The cheapest other store (Dirk) is € 1.20 less, under your € 3 threshold, and 3.4 km further.'
  }), /*#__PURE__*/React.createElement(ChartCard, null, /*#__PURE__*/React.createElement(ThresholdMeter, {
    saving: app.listId === 'weekly' ? 4.1 : 1.2,
    threshold: app.listId === 'weekly' ? app.threshold : 3,
    store: "Dirk"
  })), /*#__PURE__*/React.createElement(Muted, null, "No saving worth a trip today. Change your threshold in Settings."), /*#__PURE__*/React.createElement(GroupedSection, null, /*#__PURE__*/React.createElement(StrategyRow, {
    label: "Everything at Jumbo",
    tag: "usual",
    total: 41.6,
    recommended: true
  }), /*#__PURE__*/React.createElement(StrategyRow, {
    label: "Everything at Dirk",
    total: 40.4,
    extra: "+ 3.4 km"
  }), /*#__PURE__*/React.createElement(StrategyRow, {
    label: "Jumbo + Dirk",
    total: 39.9,
    extra: "+ 3.4 km"
  })), /*#__PURE__*/React.createElement(Notice, {
    tone: "stale",
    title: "Prices out of date"
  }, "Plus is from 3 days ago and is left out. Verdict based on 4 stores."), /*#__PURE__*/React.createElement("div", null, /*#__PURE__*/React.createElement(Button, {
    variant: "secondary",
    size: "sm",
    trailingIcon: "chevron-right",
    onClick: app.openCompare
  }, "Compare per store")));
}
window.VerdictScreen = VerdictScreen;
})(); } catch (e) { __ds_ns.__errors.push({ path: "ui_kits/ios/VerdictScreen.jsx", error: String((e && e.message) || e) }); }

// ui_kits/ios/data.jsx
try { (() => {
window.formatEuro = amount => '\u20AC\u00A0' + Number(amount).toFixed(2);
// Sample data, copy verbatim from docs/ux/wireframes-v1.html
const LOONT_DATA = {
  usual: 'Jumbo',
  priceTime: '06:10',
  lists: [{
    id: 'weekly',
    name: 'Weekly groceries',
    count: 18,
    when: 'today',
    verdict: 'yes',
    store: 'Dirk'
  }, {
    id: 'monthly',
    name: 'Monthly stock-up',
    count: 9,
    when: 'Saturday',
    verdict: 'no',
    store: 'Jumbo'
  }, {
    id: 'last',
    name: 'Last week',
    count: 17,
    when: '',
    verdict: 'reuse'
  }],
  items: [{
    id: 'milk',
    name: 'Semi-skimmed milk 1 L',
    nl: 'Halfvolle melk',
    match: 'exact',
    qty: 2,
    unit: '\u00D7'
  }, {
    id: 'bananas',
    name: 'Bananas',
    nl: 'Bananen',
    match: 'exact',
    qty: 1,
    unit: 'kg',
    step: 0.5
  }, {
    id: 'pb',
    name: 'Peanut butter 350 g',
    nl: 'Pindakaas',
    match: 'substitute',
    qty: 1,
    unit: '\u00D7',
    locked: true
  }, {
    id: 'eggs',
    name: 'Eggs, 10',
    nl: 'Eieren 10 st',
    match: 'exact',
    qty: 1,
    unit: '\u00D7'
  }, {
    id: 'chicken',
    name: 'Chicken breast 1 kg',
    nl: 'Kipfilet',
    match: 'none',
    qty: 1,
    unit: '\u00D7'
  }, {
    id: 'bread',
    name: 'Wholemeal bread',
    nl: 'Brood volkoren',
    match: 'exact',
    qty: 2,
    unit: '\u00D7'
  }],
  stores: [{
    name: 'Dirk',
    matched: '17 of 18',
    distance: '1.9 km',
    total: 54.2,
    isVerdict: true
  }, {
    name: 'Aldi',
    matched: '14 of 18',
    note: 'partly online',
    distance: '2.7 km',
    total: 51.1,
    partial: true
  }, {
    name: 'Jumbo',
    matched: '18 of 18',
    distance: '1.1 km',
    total: 58.3,
    isUsual: true
  }, {
    name: 'Albert Heijn',
    matched: '18 of 18',
    distance: '1.4 km',
    total: 61.05
  }, {
    name: 'Plus',
    matched: '16 of 18',
    distance: '4.5 km',
    total: 57.8,
    partial: true
  }, {
    name: 'Lidl',
    noPrices: true
  }],
  savedPerVerdict: [{
    label: 'Oct 5',
    value: 6.8
  }, {
    label: 'Oct 12',
    value: 5.3
  }, {
    label: 'Oct 19',
    value: 7.2
  }, {
    label: 'Oct 26',
    value: 4.1
  }],
  weeklyCheapest: [{
    label: 'Oct 5',
    store: 'Dirk',
    saving: 3.9
  }, {
    label: 'Oct 12',
    store: 'Dirk',
    saving: 2.6
  }, {
    label: 'Oct 19',
    store: 'Jumbo'
  }, {
    label: 'Oct 26',
    store: 'Dirk',
    saving: 4.1
  }],
  pbMatches: [{
    chain: 'Jumbo',
    product: 'Calv\u00E9 pindakaas 350 g',
    tier: 'exact',
    price: 3.19,
    unit: '\u20AC 0.91 / 100 g'
  }, {
    chain: 'Dirk',
    product: 'Calv\u00E9 pindakaas 350 g',
    tier: 'exact',
    price: 2.89,
    unit: '\u20AC 0.83 / 100 g'
  }, {
    chain: 'Albert Heijn',
    product: 'Calv\u00E9 pindakaas 350 g',
    tier: 'exact',
    price: 3.29,
    unit: '\u20AC 0.94 / 100 g'
  }, {
    chain: 'Aldi',
    product: 'store brand 350 g',
    tier: 'substitute',
    price: 1.99
  }, {
    chain: 'Plus',
    product: 'not found',
    tier: 'not found'
  }]
};
window.LOONT_DATA = LOONT_DATA;
})(); } catch (e) { __ds_ns.__errors.push({ path: "ui_kits/ios/data.jsx", error: String((e && e.message) || e) }); }

// ui_kits/ios/ios-frame.jsx
try { (() => {
// @ds-adherence-ignore -- omelette starter scaffold (raw elements/hex/px by design)
// Copied omelette starter. Re-running copy_starter_component with this kind overwrites this file with the latest version (page content is unaffected).

/* BEGIN USAGE */
// iOS.jsx — Simplified iOS 26 (Liquid Glass) device frame
// Based on the iOS 26 UI Kit + Figma status bar spec. No assets, no deps.
// Exports (to window): IOSDevice, IOSStatusBar, IOSNavBar, IOSGlassPill, IOSList, IOSListRow, IOSKeyboard
//
// Usage — wrap your screen content in <IOSDevice> to get the bezel, status bar
// and home indicator (props: title, dark, keyboard):
//
//   <IOSDevice title="Settings">
//     ...your screen content...
//   </IOSDevice>
//   <IOSDevice dark title="Search" keyboard>…</IOSDevice>
/* END USAGE */

// ─────────────────────────────────────────────────────────────
// Status bar
// ─────────────────────────────────────────────────────────────
function IOSStatusBar({
  dark = false,
  time = '9:41'
}) {
  const c = dark ? '#fff' : '#000';
  return /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      gap: 154,
      alignItems: 'center',
      justifyContent: 'center',
      padding: '21px 24px 19px',
      boxSizing: 'border-box',
      position: 'relative',
      zIndex: 20,
      width: '100%'
    }
  }, /*#__PURE__*/React.createElement("div", {
    style: {
      flex: 1,
      height: 22,
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center',
      paddingTop: 1.5
    }
  }, /*#__PURE__*/React.createElement("span", {
    style: {
      fontFamily: '-apple-system, "SF Pro", system-ui',
      fontWeight: 590,
      fontSize: 17,
      lineHeight: '22px',
      color: c
    }
  }, time)), /*#__PURE__*/React.createElement("div", {
    style: {
      flex: 1,
      height: 22,
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center',
      gap: 7,
      paddingTop: 1,
      paddingRight: 1
    }
  }, /*#__PURE__*/React.createElement("svg", {
    width: "19",
    height: "12",
    viewBox: "0 0 19 12"
  }, /*#__PURE__*/React.createElement("rect", {
    x: "0",
    y: "7.5",
    width: "3.2",
    height: "4.5",
    rx: "0.7",
    fill: c
  }), /*#__PURE__*/React.createElement("rect", {
    x: "4.8",
    y: "5",
    width: "3.2",
    height: "7",
    rx: "0.7",
    fill: c
  }), /*#__PURE__*/React.createElement("rect", {
    x: "9.6",
    y: "2.5",
    width: "3.2",
    height: "9.5",
    rx: "0.7",
    fill: c
  }), /*#__PURE__*/React.createElement("rect", {
    x: "14.4",
    y: "0",
    width: "3.2",
    height: "12",
    rx: "0.7",
    fill: c
  })), /*#__PURE__*/React.createElement("svg", {
    width: "17",
    height: "12",
    viewBox: "0 0 17 12"
  }, /*#__PURE__*/React.createElement("path", {
    d: "M8.5 3.2C10.8 3.2 12.9 4.1 14.4 5.6L15.5 4.5C13.7 2.7 11.2 1.5 8.5 1.5C5.8 1.5 3.3 2.7 1.5 4.5L2.6 5.6C4.1 4.1 6.2 3.2 8.5 3.2Z",
    fill: c
  }), /*#__PURE__*/React.createElement("path", {
    d: "M8.5 6.8C9.9 6.8 11.1 7.3 12 8.2L13.1 7.1C11.8 5.9 10.2 5.1 8.5 5.1C6.8 5.1 5.2 5.9 3.9 7.1L5 8.2C5.9 7.3 7.1 6.8 8.5 6.8Z",
    fill: c
  }), /*#__PURE__*/React.createElement("circle", {
    cx: "8.5",
    cy: "10.5",
    r: "1.5",
    fill: c
  })), /*#__PURE__*/React.createElement("svg", {
    width: "27",
    height: "13",
    viewBox: "0 0 27 13"
  }, /*#__PURE__*/React.createElement("rect", {
    x: "0.5",
    y: "0.5",
    width: "23",
    height: "12",
    rx: "3.5",
    stroke: c,
    strokeOpacity: "0.35",
    fill: "none"
  }), /*#__PURE__*/React.createElement("rect", {
    x: "2",
    y: "2",
    width: "20",
    height: "9",
    rx: "2",
    fill: c
  }), /*#__PURE__*/React.createElement("path", {
    d: "M25 4.5V8.5C25.8 8.2 26.5 7.2 26.5 6.5C26.5 5.8 25.8 4.8 25 4.5Z",
    fill: c,
    fillOpacity: "0.4"
  }))));
}

// ─────────────────────────────────────────────────────────────
// Liquid glass pill — blur + tint + shine
// ─────────────────────────────────────────────────────────────
function IOSGlassPill({
  children,
  dark = false,
  style = {}
}) {
  return /*#__PURE__*/React.createElement("div", {
    style: {
      height: 44,
      minWidth: 44,
      borderRadius: 9999,
      position: 'relative',
      overflow: 'hidden',
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center',
      boxShadow: dark ? '0 2px 6px rgba(0,0,0,0.35), 0 6px 16px rgba(0,0,0,0.2)' : '0 1px 3px rgba(0,0,0,0.07), 0 3px 10px rgba(0,0,0,0.06)',
      ...style
    }
  }, /*#__PURE__*/React.createElement("div", {
    style: {
      position: 'absolute',
      inset: 0,
      borderRadius: 9999,
      backdropFilter: 'blur(12px) saturate(180%)',
      WebkitBackdropFilter: 'blur(12px) saturate(180%)',
      background: dark ? 'rgba(120,120,128,0.28)' : 'rgba(255,255,255,0.5)'
    }
  }), /*#__PURE__*/React.createElement("div", {
    style: {
      position: 'absolute',
      inset: 0,
      borderRadius: 9999,
      boxShadow: dark ? 'inset 1.5px 1.5px 1px rgba(255,255,255,0.15), inset -1px -1px 1px rgba(255,255,255,0.08)' : 'inset 1.5px 1.5px 1px rgba(255,255,255,0.7), inset -1px -1px 1px rgba(255,255,255,0.4)',
      border: dark ? '0.5px solid rgba(255,255,255,0.15)' : '0.5px solid rgba(0,0,0,0.06)'
    }
  }), /*#__PURE__*/React.createElement("div", {
    style: {
      position: 'relative',
      zIndex: 1,
      display: 'flex',
      alignItems: 'center',
      padding: '0 4px'
    }
  }, children));
}

// ─────────────────────────────────────────────────────────────
// Navigation bar — glass pills + large title
// ─────────────────────────────────────────────────────────────
function IOSNavBar({
  title = 'Title',
  dark = false,
  trailingIcon = true
}) {
  const muted = dark ? 'rgba(255,255,255,0.6)' : '#404040';
  const text = dark ? '#fff' : '#000';
  const pillIcon = content => /*#__PURE__*/React.createElement(IOSGlassPill, {
    dark: dark
  }, /*#__PURE__*/React.createElement("div", {
    style: {
      width: 36,
      height: 36,
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center'
    }
  }, content));
  return /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      flexDirection: 'column',
      gap: 10,
      paddingTop: 62,
      paddingBottom: 10,
      position: 'relative',
      zIndex: 5
    }
  }, /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'space-between',
      padding: '0 16px'
    }
  }, pillIcon(/*#__PURE__*/React.createElement("svg", {
    width: "12",
    height: "20",
    viewBox: "0 0 12 20",
    fill: "none",
    style: {
      marginLeft: -1
    }
  }, /*#__PURE__*/React.createElement("path", {
    d: "M10 2L2 10l8 8",
    stroke: muted,
    strokeWidth: "2.5",
    strokeLinecap: "round",
    strokeLinejoin: "round"
  }))), trailingIcon && pillIcon(/*#__PURE__*/React.createElement("svg", {
    width: "22",
    height: "6",
    viewBox: "0 0 22 6"
  }, /*#__PURE__*/React.createElement("circle", {
    cx: "3",
    cy: "3",
    r: "2.5",
    fill: muted
  }), /*#__PURE__*/React.createElement("circle", {
    cx: "11",
    cy: "3",
    r: "2.5",
    fill: muted
  }), /*#__PURE__*/React.createElement("circle", {
    cx: "19",
    cy: "3",
    r: "2.5",
    fill: muted
  })))), /*#__PURE__*/React.createElement("div", {
    style: {
      padding: '0 16px',
      fontFamily: '-apple-system, system-ui',
      fontSize: 34,
      fontWeight: 700,
      lineHeight: '41px',
      color: text,
      letterSpacing: 0.4
    }
  }, title));
}

// ─────────────────────────────────────────────────────────────
// Grouped list (inset card, r:26) + row (52px)
// ─────────────────────────────────────────────────────────────
function IOSListRow({
  title,
  detail,
  icon,
  chevron = true,
  isLast = false,
  dark = false
}) {
  const text = dark ? '#fff' : '#000';
  const sec = dark ? 'rgba(235,235,245,0.6)' : 'rgba(60,60,67,0.6)';
  const ter = dark ? 'rgba(235,235,245,0.3)' : 'rgba(60,60,67,0.3)';
  const sep = dark ? 'rgba(84,84,88,0.65)' : 'rgba(60,60,67,0.12)';
  return /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      alignItems: 'center',
      minHeight: 52,
      padding: '0 16px',
      position: 'relative',
      fontFamily: '-apple-system, system-ui',
      fontSize: 17,
      letterSpacing: -0.43
    }
  }, icon && /*#__PURE__*/React.createElement("div", {
    style: {
      width: 30,
      height: 30,
      borderRadius: 7,
      background: icon,
      marginRight: 12,
      flexShrink: 0
    }
  }), /*#__PURE__*/React.createElement("div", {
    style: {
      flex: 1,
      color: text
    }
  }, title), detail && /*#__PURE__*/React.createElement("span", {
    style: {
      color: sec,
      marginRight: 6
    }
  }, detail), chevron && /*#__PURE__*/React.createElement("svg", {
    width: "8",
    height: "14",
    viewBox: "0 0 8 14",
    style: {
      flexShrink: 0
    }
  }, /*#__PURE__*/React.createElement("path", {
    d: "M1 1l6 6-6 6",
    stroke: ter,
    strokeWidth: "2",
    fill: "none",
    strokeLinecap: "round",
    strokeLinejoin: "round"
  })), !isLast && /*#__PURE__*/React.createElement("div", {
    style: {
      position: 'absolute',
      bottom: 0,
      right: 0,
      left: icon ? 58 : 16,
      height: 0.5,
      background: sep
    }
  }));
}
function IOSList({
  header,
  children,
  dark = false
}) {
  const hc = dark ? 'rgba(235,235,245,0.6)' : 'rgba(60,60,67,0.6)';
  const bg = dark ? '#1C1C1E' : '#fff';
  return /*#__PURE__*/React.createElement("div", null, header && /*#__PURE__*/React.createElement("div", {
    style: {
      fontFamily: '-apple-system, system-ui',
      fontSize: 13,
      color: hc,
      textTransform: 'uppercase',
      padding: '8px 36px 6px',
      letterSpacing: -0.08
    }
  }, header), /*#__PURE__*/React.createElement("div", {
    style: {
      background: bg,
      borderRadius: 26,
      margin: '0 16px',
      overflow: 'hidden'
    }
  }, children));
}

// ─────────────────────────────────────────────────────────────
// Device frame
// ─────────────────────────────────────────────────────────────
function IOSDevice({
  children,
  width = 402,
  height = 874,
  dark = false,
  title,
  keyboard = false
}) {
  return (
    /*#__PURE__*/
    // data-om-starter: inert presence marker — Claude Design's starter-usage
    // probe reads it; it renders nothing. Keep it on this root element.
    React.createElement("div", {
      "data-om-starter": "ios-frame",
      style: {
        width,
        height,
        borderRadius: 48,
        overflow: 'hidden',
        position: 'relative',
        background: dark ? '#000' : '#F2F2F7',
        boxShadow: '0 40px 80px rgba(0,0,0,0.18), 0 0 0 1px rgba(0,0,0,0.12)',
        fontFamily: '-apple-system, system-ui, sans-serif',
        WebkitFontSmoothing: 'antialiased'
      }
    }, /*#__PURE__*/React.createElement("div", {
      style: {
        position: 'absolute',
        top: 11,
        left: '50%',
        transform: 'translateX(-50%)',
        width: 126,
        height: 37,
        borderRadius: 24,
        background: '#000',
        zIndex: 50
      }
    }), /*#__PURE__*/React.createElement("div", {
      style: {
        position: 'absolute',
        top: 0,
        left: 0,
        right: 0,
        zIndex: 10
      }
    }, /*#__PURE__*/React.createElement(IOSStatusBar, {
      dark: dark
    })), /*#__PURE__*/React.createElement("div", {
      style: {
        height: '100%',
        display: 'flex',
        flexDirection: 'column'
      }
    }, title !== undefined && /*#__PURE__*/React.createElement(IOSNavBar, {
      title: title,
      dark: dark
    }), /*#__PURE__*/React.createElement("div", {
      style: {
        flex: 1,
        overflow: 'auto'
      }
    }, children), keyboard && /*#__PURE__*/React.createElement(IOSKeyboard, {
      dark: dark
    })), /*#__PURE__*/React.createElement("div", {
      style: {
        position: 'absolute',
        bottom: 0,
        left: 0,
        right: 0,
        zIndex: 60,
        height: 34,
        display: 'flex',
        justifyContent: 'center',
        alignItems: 'flex-end',
        paddingBottom: 8,
        pointerEvents: 'none'
      }
    }, /*#__PURE__*/React.createElement("div", {
      style: {
        width: 139,
        height: 5,
        borderRadius: 100,
        background: dark ? 'rgba(255,255,255,0.7)' : 'rgba(0,0,0,0.25)'
      }
    })))
  );
}

// ─────────────────────────────────────────────────────────────
// Keyboard — iOS 26 liquid glass
// ─────────────────────────────────────────────────────────────
function IOSKeyboard({
  dark = false
}) {
  const glyph = dark ? 'rgba(255,255,255,0.7)' : '#595959';
  const sugg = dark ? 'rgba(255,255,255,0.6)' : '#333';
  const keyBg = dark ? 'rgba(255,255,255,0.22)' : 'rgba(255,255,255,0.85)';

  // special-key icons
  const icons = {
    shift: /*#__PURE__*/React.createElement("svg", {
      width: "19",
      height: "17",
      viewBox: "0 0 19 17"
    }, /*#__PURE__*/React.createElement("path", {
      d: "M9.5 1L1 9.5h4.5V16h8V9.5H18L9.5 1z",
      fill: glyph
    })),
    del: /*#__PURE__*/React.createElement("svg", {
      width: "23",
      height: "17",
      viewBox: "0 0 23 17"
    }, /*#__PURE__*/React.createElement("path", {
      d: "M7 1h13a2 2 0 012 2v11a2 2 0 01-2 2H7l-6-7.5L7 1z",
      fill: "none",
      stroke: glyph,
      strokeWidth: "1.6",
      strokeLinejoin: "round"
    }), /*#__PURE__*/React.createElement("path", {
      d: "M10 5l7 7M17 5l-7 7",
      stroke: glyph,
      strokeWidth: "1.6",
      strokeLinecap: "round"
    })),
    ret: /*#__PURE__*/React.createElement("svg", {
      width: "20",
      height: "14",
      viewBox: "0 0 20 14"
    }, /*#__PURE__*/React.createElement("path", {
      d: "M18 1v6H4m0 0l4-4M4 7l4 4",
      fill: "none",
      stroke: "#fff",
      strokeWidth: "1.8",
      strokeLinecap: "round",
      strokeLinejoin: "round"
    }))
  };
  const key = (content, {
    w,
    flex,
    ret,
    fs = 25,
    k
  } = {}) => /*#__PURE__*/React.createElement("div", {
    key: k,
    style: {
      height: 42,
      borderRadius: 8.5,
      flex: flex ? 1 : undefined,
      width: w,
      minWidth: 0,
      background: ret ? '#08f' : keyBg,
      boxShadow: '0 1px 0 rgba(0,0,0,0.075)',
      display: 'flex',
      alignItems: 'center',
      justifyContent: 'center',
      fontFamily: '-apple-system, "SF Compact", system-ui',
      fontSize: fs,
      fontWeight: 458,
      color: ret ? '#fff' : glyph
    }
  }, content);
  const row = (keys, pad = 0) => /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      gap: 6.5,
      justifyContent: 'center',
      padding: `0 ${pad}px`
    }
  }, keys.map(l => key(l, {
    flex: true,
    k: l
  })));
  return /*#__PURE__*/React.createElement("div", {
    style: {
      position: 'relative',
      zIndex: 15,
      borderRadius: 27,
      overflow: 'hidden',
      padding: '11px 0 2px',
      display: 'flex',
      flexDirection: 'column',
      alignItems: 'center',
      boxShadow: dark ? '0 -2px 20px rgba(0,0,0,0.09)' : '0 -1px 6px rgba(0,0,0,0.018), 0 -3px 20px rgba(0,0,0,0.012)'
    }
  }, /*#__PURE__*/React.createElement("div", {
    style: {
      position: 'absolute',
      inset: 0,
      borderRadius: 27,
      backdropFilter: 'blur(12px) saturate(180%)',
      WebkitBackdropFilter: 'blur(12px) saturate(180%)',
      background: dark ? 'rgba(120,120,128,0.14)' : 'rgba(255,255,255,0.25)'
    }
  }), /*#__PURE__*/React.createElement("div", {
    style: {
      position: 'absolute',
      inset: 0,
      borderRadius: 27,
      boxShadow: dark ? 'inset 1.5px 1.5px 1px rgba(255,255,255,0.15)' : 'inset 1.5px 1.5px 1px rgba(255,255,255,0.7), inset -1px -1px 1px rgba(255,255,255,0.4)',
      border: dark ? '0.5px solid rgba(255,255,255,0.15)' : '0.5px solid rgba(0,0,0,0.06)',
      pointerEvents: 'none'
    }
  }), /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      gap: 20,
      alignItems: 'center',
      padding: '8px 22px 13px',
      width: '100%',
      boxSizing: 'border-box',
      position: 'relative'
    }
  }, ['"The"', 'the', 'to'].map((w, i) => /*#__PURE__*/React.createElement(React.Fragment, {
    key: i
  }, i > 0 && /*#__PURE__*/React.createElement("div", {
    style: {
      width: 1,
      height: 25,
      background: '#ccc',
      opacity: 0.3
    }
  }), /*#__PURE__*/React.createElement("div", {
    style: {
      flex: 1,
      textAlign: 'center',
      fontFamily: '-apple-system, system-ui',
      fontSize: 17,
      color: sugg,
      letterSpacing: -0.43,
      lineHeight: '22px'
    }
  }, w)))), /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      flexDirection: 'column',
      gap: 13,
      padding: '0 6.5px',
      width: '100%',
      boxSizing: 'border-box',
      position: 'relative'
    }
  }, row(['q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p']), row(['a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l'], 20), /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      gap: 14.25,
      alignItems: 'center'
    }
  }, key(icons.shift, {
    w: 45,
    k: 'shift'
  }), /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      gap: 6.5,
      flex: 1
    }
  }, ['z', 'x', 'c', 'v', 'b', 'n', 'm'].map(l => key(l, {
    flex: true,
    k: l
  }))), key(icons.del, {
    w: 45,
    k: 'del'
  })), /*#__PURE__*/React.createElement("div", {
    style: {
      display: 'flex',
      gap: 6,
      alignItems: 'center'
    }
  }, key('ABC', {
    w: 92.25,
    fs: 18,
    k: 'abc'
  }), key('', {
    flex: true,
    k: 'space'
  }), key(icons.ret, {
    w: 92.25,
    ret: true,
    k: 'ret'
  }))), /*#__PURE__*/React.createElement("div", {
    style: {
      height: 56,
      width: '100%',
      position: 'relative'
    }
  }));
}
Object.assign(window, {
  IOSDevice,
  IOSStatusBar,
  IOSNavBar,
  IOSGlassPill,
  IOSList,
  IOSListRow,
  IOSKeyboard
});
})(); } catch (e) { __ds_ns.__errors.push({ path: "ui_kits/ios/ios-frame.jsx", error: String((e && e.message) || e) }); }

__ds_ns.SavingsBars = __ds_scope.SavingsBars;

__ds_ns.StoreBars = __ds_scope.StoreBars;

__ds_ns.ThresholdMeter = __ds_scope.ThresholdMeter;

__ds_ns.WeekStrip = __ds_scope.WeekStrip;

__ds_ns.AppIcon = __ds_scope.AppIcon;

__ds_ns.Button = __ds_scope.Button;

__ds_ns.ICON_NAMES = __ds_scope.ICON_NAMES;

__ds_ns.Icon = __ds_scope.Icon;

__ds_ns.IconButton = __ds_scope.IconButton;

__ds_ns.Wordmark = __ds_scope.Wordmark;

__ds_ns.MatchDot = __ds_scope.MatchDot;

__ds_ns.Money = __ds_scope.Money;

__ds_ns.Pill = __ds_scope.Pill;

__ds_ns.PriceAge = __ds_scope.PriceAge;

__ds_ns.Notice = __ds_scope.Notice;

__ds_ns.Sheet = __ds_scope.Sheet;

__ds_ns.CheckRow = __ds_scope.CheckRow;

__ds_ns.ChoiceRow = __ds_scope.ChoiceRow;

__ds_ns.QuantityStepper = __ds_scope.QuantityStepper;

__ds_ns.SearchField = __ds_scope.SearchField;

__ds_ns.Segmented = __ds_scope.Segmented;

__ds_ns.Switch = __ds_scope.Switch;

__ds_ns.TextField = __ds_scope.TextField;

__ds_ns.GroupedSection = __ds_scope.GroupedSection;

__ds_ns.ListRow = __ds_scope.ListRow;

__ds_ns.NavBar = __ds_scope.NavBar;

__ds_ns.TabBar = __ds_scope.TabBar;

__ds_ns.InsightRow = __ds_scope.InsightRow;

__ds_ns.SavingsHero = __ds_scope.SavingsHero;

__ds_ns.StoreRow = __ds_scope.StoreRow;

__ds_ns.StrategyRow = __ds_scope.StrategyRow;

__ds_ns.VerdictCard = __ds_scope.VerdictCard;

})();
