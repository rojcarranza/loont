import React from 'react';

const SIZES = {
  xl: 'var(--weight-heavy) var(--size-money)/var(--lh-money) var(--font-display)',
  lg: 'var(--weight-heavy) 28px/34px var(--font-display)',
  md: 'var(--weight-bold) 18px/24px var(--font-text)',
  sm: 'var(--weight-semibold) 16px/22px var(--font-text)'
};
const TONES = { strong: 'var(--text-strong)', brand: 'var(--leaf-700)', saving: 'var(--saving)', muted: 'var(--text-muted)' };

export function formatEuro(amount) {
  return '\u20AC\u00A0' + Number(amount).toFixed(2);
}

// Euro amounts are written "€ 4.10": symbol, thin gap, two decimals, tabular figures.
export function Money({ amount, size = 'md', tone = 'strong', prefix, partial = false, style }) {
  return (
    <span style={Object.assign({ font: SIZES[size] || SIZES.md, color: TONES[tone] || TONES.strong, fontVariantNumeric: 'tabular-nums', letterSpacing: size === 'xl' || size === 'lg' ? '-0.02em' : 0, whiteSpace: 'nowrap' }, style)}>
      {prefix}{formatEuro(amount)}{partial ? '*' : ''}
    </span>
  );
}
