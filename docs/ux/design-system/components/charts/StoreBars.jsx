import React from 'react';
import { formatEuro } from '../display/Money.jsx';

// Your list, totalled at every store, as horizontal bars. Bars start at a stated baseline so small differences stay visible.
export function StoreBars({ stores = [], usual, baseline, style }) {
  const priced = stores.filter(s => !s.noPrices);
  const max = Math.max.apply(null, priced.map(s => s.total));
  const min = Math.min.apply(null, priced.map(s => s.total));
  const base = baseline != null ? baseline : Math.max(0, Math.floor((min - (max - min)) / 10) * 10);
  const usualTotal = (priced.find(s => s.name === usual) || {}).total;
  return (
    <div style={Object.assign({ display: 'flex', flexDirection: 'column', gap: 16 }, style)}>
      {stores.map(s => {
        const pct = s.noPrices ? 0 : Math.max(4, ((s.total - base) / (max - base)) * 100);
        const diff = usualTotal != null && !s.noPrices && s.name !== usual ? s.total - usualTotal : null;
        const fill = s.isVerdict ? 'var(--brand)' : s.isUsual ? 'var(--ink-700)' : 'var(--leaf-200)';
        return (
          <div key={s.name} style={{ display: 'grid', gridTemplateColumns: 'minmax(0,1fr) auto', columnGap: 12, rowGap: 6, alignItems: 'center' }}>
            <span style={{ display: 'flex', alignItems: 'center', gap: 8, minWidth: 0 }}>
              <span style={{ font: '700 17px/22px var(--font-text)', color: s.noPrices ? 'var(--text-muted)' : 'var(--text-strong)' }}>{s.name}</span>
              {s.isVerdict ? <span style={{ font: '700 12px/16px var(--font-text)', color: 'var(--text-on-brand)', background: 'var(--brand)', borderRadius: 999, padding: '2px 8px' }}>verdict</span> : null}
              {s.isUsual ? <span style={{ font: '700 12px/16px var(--font-text)', color: 'var(--text-body)', border: '1.5px solid var(--border-default)', borderRadius: 999, padding: '1px 8px' }}>usual</span> : null}
            </span>
            <span style={{ font: (s.isVerdict ? '800' : '600') + ' 17px/22px var(--font-text)', color: s.noPrices ? 'var(--text-faint)' : 'var(--text-strong)', fontVariantNumeric: 'tabular-nums', textAlign: 'right' }}>{s.noPrices ? '\u2014' : formatEuro(s.total) + (s.partial ? '*' : '')}</span>
            <span style={{ gridColumn: '1 / -1', height: 14, borderRadius: 7, background: 'var(--surface-sunken)', position: 'relative', overflow: 'hidden', border: s.noPrices ? '1.5px dashed var(--border-default)' : 'none' }}>
              {s.noPrices ? null : <span style={{ position: 'absolute', left: 0, top: 0, bottom: 0, width: pct + '%', borderRadius: 7, background: s.partial ? 'repeating-linear-gradient(135deg,' + fill + ' 0 6px, var(--leaf-100) 6px 9px)' : fill, transition: 'width var(--dur-slow) var(--ease-standard)' }}></span>}
            </span>
            <span style={{ gridColumn: '1 / -1', display: 'flex', justifyContent: 'space-between', gap: 8, font: 'var(--type-footnote)', color: 'var(--text-muted)' }}>
              <span>{s.noPrices ? (s.note || 'No prices available') : [s.matched, s.note, s.distance].filter(Boolean).join(' \u00B7 ')}</span>
              {diff != null ? <span style={{ fontWeight: 700, color: diff < 0 ? 'var(--leaf-700)' : 'var(--text-muted)', whiteSpace: 'nowrap' }}>{diff < 0 ? formatEuro(-diff) + ' less' : formatEuro(diff) + ' more'}</span> : null}
            </span>
          </div>
        );
      })}
      <span style={{ font: 'var(--type-caption)', color: 'var(--text-faint)' }}>{'Bars start at ' + formatEuro(base) + '.'}{usual ? ' Differences compared with ' + usual + ', your usual store.' : ''}</span>
    </div>
  );
}
