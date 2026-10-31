import React from 'react';
import { formatEuro } from '../display/Money.jsx';

// Insights hero: "Saved this month" with the euro amount. Only counts verdicts the user marked Done.
export function SavingsHero({ label = 'Saved this month', amount = 0, caption, style }) {
  return (
    <section style={Object.assign({ position: 'relative', clipPath: 'inset(0 round var(--radius-xl))', borderRadius: 'var(--radius-xl)', background: 'var(--leaf-700)', color: '#fff', padding: '22px 22px 24px', display: 'flex', flexDirection: 'column', gap: 6 }, style)}>
      <span aria-hidden="true" style={{ position: 'absolute', right: -34, bottom: -64, width: 120, height: 120, borderRadius: '50%', background: 'var(--apricot-500)' }}></span>
      <span style={{ position: 'relative', font: '700 15px/20px var(--font-text)', letterSpacing: 'var(--tracking-caps)', textTransform: 'uppercase', color: 'var(--leaf-100)' }}>{label}</span>
      <span style={{ position: 'relative', font: '800 56px/60px var(--font-display)', letterSpacing: '-0.03em', fontVariantNumeric: 'tabular-nums' }}>{formatEuro(amount)}</span>
      {caption ? <span style={{ position: 'relative', font: 'var(--type-callout)', color: 'var(--leaf-50)', textWrap: 'pretty' }}>{caption}</span> : null}
    </section>
  );
}
