import React from 'react';
import { formatEuro } from '../display/Money.jsx';

// Shows the saving against the user's own threshold: past the marker = worth the trip.
export function ThresholdMeter({ saving = 0, threshold = 3, store, style }) {
  const max = Math.max(saving, threshold) * 1.5;
  const pass = saving >= threshold;
  const sp = Math.min(100, (saving / max) * 100), tp = (threshold / max) * 100;
  return (
    <div style={Object.assign({ display: 'flex', flexDirection: 'column', gap: 10 }, style)}>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'baseline', gap: 12 }}>
        <span style={{ font: 'var(--type-callout)', color: 'var(--text-body)' }}>{store ? 'Saving at ' + store : 'Saving'}</span>
        <span style={{ font: '800 22px/28px var(--font-display)', color: pass ? 'var(--leaf-700)' : 'var(--text-strong)', fontVariantNumeric: 'tabular-nums' }}>{formatEuro(saving)}</span>
      </div>
      <div style={{ position: 'relative', height: 20, borderRadius: 10, background: 'var(--surface-sunken)' }}>
        <span style={{ position: 'absolute', left: 0, top: 0, bottom: 0, width: sp + '%', borderRadius: 10, background: pass ? 'var(--brand)' : 'var(--ink-400)', transition: 'width var(--dur-slow) var(--ease-standard)' }}></span>
        <span style={{ position: 'absolute', left: tp + '%', top: -6, bottom: -6, width: 3, marginLeft: -1.5, borderRadius: 2, background: 'var(--ink-900)' }}></span>
      </div>
      <div style={{ position: 'relative', height: 20 }}>
        <span style={{ position: 'absolute', left: tp + '%', transform: 'translateX(-50%)', whiteSpace: 'nowrap', font: '600 13px/18px var(--font-text)', color: 'var(--text-strong)' }}>{'Your threshold ' + formatEuro(threshold)}</span>
      </div>
    </div>
  );
}
