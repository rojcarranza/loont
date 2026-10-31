import React from 'react';
import { formatEuro } from '../display/Money.jsx';

// Vertical bars of saved euros (per followed verdict, per week or per month). The last bar is highlighted.
export function SavingsBars({ data = [], height = 120, style }) {
  const max = Math.max.apply(null, data.map(d => d.value).concat([1]));
  return (
    <div style={Object.assign({ display: 'grid', gridTemplateColumns: 'repeat(' + data.length + ', minmax(0,1fr))', gap: 10, alignItems: 'end' }, style)}>
      {data.map((d, i) => {
        const last = i === data.length - 1;
        return (
          <div key={i} style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 6 }}>
            <span style={{ font: '700 14px/18px var(--font-text)', color: last ? 'var(--leaf-700)' : 'var(--text-body)', fontVariantNumeric: 'tabular-nums', whiteSpace: 'nowrap' }}>{formatEuro(d.value)}</span>
            <span style={{ width: '100%', maxWidth: 56, height: Math.max(6, (d.value / max) * height), borderRadius: '10px 10px 4px 4px', background: last ? 'var(--brand)' : 'var(--leaf-200)' }}></span>
            <span style={{ font: 'var(--type-caption)', color: 'var(--text-muted)', textAlign: 'center' }}>{d.label}</span>
          </div>
        );
      })}
    </div>
  );
}
