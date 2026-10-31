import React from 'react';
import { formatEuro } from '../display/Money.jsx';

// Which store was cheapest for a list, week by week. Green tile = another store beat your usual one.
export function WeekStrip({ weeks = [], usual, style }) {
  return (
    <div style={Object.assign({ display: 'grid', gridTemplateColumns: weeks.length >= 4 ? 'repeat(2, minmax(0,1fr))' : 'repeat(' + weeks.length + ', minmax(0,1fr))', gap: 8 }, style)}>
      {weeks.map((w, i) => {
        const other = w.store !== usual;
        return (
          <div key={i} style={{ borderRadius: 'var(--radius-md)', padding: '10px 10px 12px', background: other ? 'var(--leaf-50)' : 'var(--surface-sunken)', border: '1.5px solid ' + (other ? 'var(--leaf-200)' : 'var(--border-hairline)'), display: 'flex', flexDirection: 'column', gap: 4, minWidth: 0 }}>
            <span style={{ font: 'var(--type-caption)', color: 'var(--text-muted)' }}>{w.label}</span>
            <span style={{ font: '800 18px/22px var(--font-display)', color: other ? 'var(--leaf-700)' : 'var(--text-strong)', overflowWrap: 'anywhere' }}>{w.store}</span>
            <span style={{ font: '600 13px/18px var(--font-text)', color: other ? 'var(--leaf-700)' : 'var(--text-muted)', fontVariantNumeric: 'tabular-nums' }}>{other ? formatEuro(w.saving) + ' less' : 'cheapest'}</span>
          </div>
        );
      })}
    </div>
  );
}
