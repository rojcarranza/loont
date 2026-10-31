import React from 'react';

export function Segmented({ options = [], value, onChange, style }) {
  return (
    <div role="tablist" style={Object.assign({ display: 'flex', padding: 3, gap: 2, borderRadius: 'var(--radius-sm)', background: 'var(--surface-pressed)' }, style)}>
      {options.map(o => {
        const id = typeof o === 'string' ? o : o.value; const lab = typeof o === 'string' ? o : o.label; const on = id === value;
        return <button key={id} role="tab" aria-selected={on} type="button" onClick={() => onChange && onChange(id)} style={{ flex: 1, minHeight: 40, border: 'none', borderRadius: 8, cursor: 'pointer', font: (on ? '700' : '600') + ' 15px/20px var(--font-text)', color: on ? 'var(--text-strong)' : 'var(--text-muted)', background: on ? 'var(--surface-card)' : 'transparent', boxShadow: on ? 'var(--shadow-card)' : 'none' }}>{lab}</button>;
      })}
    </div>
  );
}
