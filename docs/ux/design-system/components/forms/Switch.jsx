import React from 'react';

export function Switch({ checked = false, onChange, label, disabled = false, style }) {
  return (
    <button type="button" role="switch" aria-checked={checked} aria-label={label} disabled={disabled} onClick={() => onChange && onChange(!checked)}
      style={Object.assign({ width: 56, height: 34, borderRadius: 999, border: 'none', padding: 3, background: checked ? 'var(--brand)' : 'var(--cream-300)', cursor: 'pointer', opacity: disabled ? 0.4 : 1, transition: 'background var(--dur-base)', flexShrink: 0 }, style)}>
      <span style={{ display: 'block', width: 28, height: 28, borderRadius: '50%', background: '#fff', boxShadow: '0 2px 4px rgba(0,0,0,.18)', transform: checked ? 'translateX(22px)' : 'none', transition: 'transform var(--dur-base) var(--ease-spring)' }}></span>
    </button>
  );
}
