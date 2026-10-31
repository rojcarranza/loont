import React from 'react';
import { Pill } from '../display/Pill.jsx';
import { formatEuro } from '../display/Money.jsx';

// Compare-per-store row. Chain names are text only: never logos or chain colours.
export function StoreRow({ name, matched, distance, total, partial = false, isVerdict = false, isUsual = false, noPrices = false, note, onClick, style }) {
  const Tag = onClick ? 'button' : 'div';
  return (
    <Tag type={onClick ? 'button' : undefined} onClick={onClick} style={Object.assign({ display: 'flex', alignItems: 'center', gap: 12, width: '100%', minHeight: 68, padding: '12px var(--row-padding-x)', border: 'none', background: isVerdict ? 'var(--brand-soft)' : 'transparent', textAlign: 'left', font: 'inherit', cursor: onClick ? 'pointer' : 'default' }, style)}>
      <span style={{ flex: 1, minWidth: 0 }}>
        <span style={{ display: 'flex', alignItems: 'center', gap: 8, flexWrap: 'wrap' }}>
          <span style={{ font: '700 18px/24px var(--font-text)', color: noPrices ? 'var(--text-muted)' : 'var(--text-strong)' }}>{name}</span>
          {isVerdict ? <Pill tone="yes" size="sm">verdict</Pill> : null}
          {isUsual ? <Pill tone="outline" size="sm">usual</Pill> : null}
        </span>
        <span style={{ display: 'block', font: 'var(--type-footnote)', color: 'var(--text-muted)' }}>{noPrices ? (note || 'No prices available') : [matched, note, distance].filter(Boolean).join(' \u00B7 ')}</span>
      </span>
      <span style={{ font: (isVerdict ? '800' : '600') + ' 18px/24px var(--font-text)', color: noPrices ? 'var(--text-faint)' : 'var(--text-strong)', fontVariantNumeric: 'tabular-nums' }}>{noPrices ? '\u2014' : formatEuro(total) + (partial ? '*' : '')}</span>
    </Tag>
  );
}
