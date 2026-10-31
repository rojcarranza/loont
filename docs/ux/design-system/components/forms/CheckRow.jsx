import React from 'react';
import { Icon } from '../core/Icon.jsx';

// Aisle checklist item: big round tick target; ticked items go quiet and struck through.
export function CheckRow({ label, detail, checked = false, onChange, style }) {
  return (
    <button type="button" role="checkbox" aria-checked={checked} onClick={() => onChange && onChange(!checked)}
      style={Object.assign({ display: 'flex', alignItems: 'center', gap: 14, width: '100%', minHeight: 'var(--row-min-h)', padding: '10px var(--row-padding-x)', border: 'none', background: 'transparent', textAlign: 'left', cursor: 'pointer' }, style)}>
      <span style={{ width: 30, height: 30, borderRadius: '50%', flexShrink: 0, display: 'flex', alignItems: 'center', justifyContent: 'center', border: checked ? 'none' : '2px solid var(--border-default)', background: checked ? 'var(--brand)' : 'var(--surface-card)', color: 'var(--text-on-brand)', transition: 'background var(--dur-fast)' }}>
        {checked ? <Icon name="check" size={18} strokeWidth={3} /> : null}
      </span>
      <span style={{ flex: 1, minWidth: 0 }}>
        <span style={{ display: 'block', font: 'var(--type-body)', fontWeight: 600, color: checked ? 'var(--text-faint)' : 'var(--text-strong)', textDecoration: checked ? 'line-through' : 'none' }}>{label}</span>
        {detail ? <span style={{ display: 'block', font: 'var(--type-footnote)', color: 'var(--text-muted)' }}>{detail}</span> : null}
      </span>
    </button>
  );
}
