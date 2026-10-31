import React from 'react';
import { Icon } from '../core/Icon.jsx';
import { formatEuro } from '../display/Money.jsx';

// One of the three strategies under a verdict: single store, usual store, best split.
export function StrategyRow({ label, total, extra, tag, recommended = false, style }) {
  return (
    <div style={Object.assign({ display: 'flex', alignItems: 'center', gap: 12, minHeight: 'var(--row-min-h)', padding: '10px var(--row-padding-x)' }, style)}>
      <span style={{ width: 24, color: 'var(--brand)', flexShrink: 0 }}>{recommended ? <Icon name="circle-check" size={24} strokeWidth={2.25} /> : null}</span>
      <span style={{ flex: 1, minWidth: 0, font: 'var(--type-body)', fontWeight: recommended ? 700 : 500, color: 'var(--text-strong)' }}>
        {label}{tag ? <span style={{ font: 'var(--type-footnote)', color: 'var(--text-muted)', marginLeft: 6 }}>({tag})</span> : null}
      </span>
      <span style={{ textAlign: 'right' }}>
        <span style={{ display: 'block', font: (recommended ? '800' : '600') + ' 18px/24px var(--font-text)', color: 'var(--text-strong)', fontVariantNumeric: 'tabular-nums' }}>{formatEuro(total)}</span>
        {extra ? <span style={{ display: 'block', font: 'var(--type-footnote)', color: 'var(--text-muted)' }}>{extra}</span> : null}
      </span>
    </div>
  );
}
