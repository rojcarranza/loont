import React from 'react';

export function TextField({ label, value, placeholder, hint, onChange, type = 'text', style }) {
  return (
    <label style={Object.assign({ display: 'flex', flexDirection: 'column', gap: 6 }, style)}>
      {label ? <span style={{ font: '600 15px/20px var(--font-text)', color: 'var(--text-strong)' }}>{label}</span> : null}
      <input type={type} value={value} placeholder={placeholder} onChange={e => onChange && onChange(e.target.value)}
        style={{ minHeight: 52, padding: '0 16px', borderRadius: 'var(--radius-md)', border: '1.5px solid var(--border-default)', background: 'var(--surface-card)', font: 'var(--type-body)', color: 'var(--text-strong)', outline: 'none' }} />
      {hint ? <span style={{ font: 'var(--type-footnote)', color: 'var(--text-muted)' }}>{hint}</span> : null}
    </label>
  );
}
