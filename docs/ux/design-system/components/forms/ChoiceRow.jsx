import React from 'react';
import { Icon } from '../core/Icon.jsx';

// Single-choice row for set-up and settings pickers ("Where do you usually shop?").
export function ChoiceRow({ label, detail, selected = false, icon, onSelect, style }) {
  return (
    <button type="button" role="radio" aria-checked={selected} onClick={onSelect}
      style={Object.assign({ display: 'flex', alignItems: 'center', gap: 14, width: '100%', minHeight: 'var(--row-min-h)', padding: '10px var(--row-padding-x)', border: 'none', background: selected ? 'var(--brand-soft)' : 'transparent', textAlign: 'left', cursor: 'pointer' }, style)}>
      {icon ? <span style={{ color: selected ? 'var(--leaf-700)' : 'var(--text-muted)' }}><Icon name={icon} size={24} /></span> : null}
      <span style={{ flex: 1, minWidth: 0 }}>
        <span style={{ display: 'block', font: 'var(--type-body)', fontWeight: selected ? 700 : 500, color: 'var(--text-strong)' }}>{label}</span>
        {detail ? <span style={{ display: 'block', font: 'var(--type-footnote)', color: 'var(--text-muted)' }}>{detail}</span> : null}
      </span>
      <span style={{ width: 28, height: 28, borderRadius: '50%', flexShrink: 0, display: 'flex', alignItems: 'center', justifyContent: 'center', border: selected ? 'none' : '2px solid var(--border-default)', background: selected ? 'var(--brand)' : 'transparent', color: 'var(--text-on-brand)' }}>
        {selected ? <Icon name="check" size={17} strokeWidth={3} /> : null}
      </span>
    </button>
  );
}
