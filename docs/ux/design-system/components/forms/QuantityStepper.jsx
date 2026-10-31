import React from 'react';
import { Icon } from '../core/Icon.jsx';

function StepBtn({ icon, label, onClick, disabled }) {
  return <button type="button" aria-label={label} disabled={disabled} onClick={onClick} style={{ width: 40, height: 40, borderRadius: '50%', border: 'none', background: 'var(--surface-card)', color: 'var(--text-strong)', boxShadow: 'var(--shadow-card)', display: 'flex', alignItems: 'center', justifyContent: 'center', cursor: 'pointer', opacity: disabled ? 0.35 : 1, padding: 0 }}><Icon name={icon} size={20} strokeWidth={2.5} /></button>;
}

// Quantity with big − / + targets. unit "×" for pieces, or "kg", "g", "L".
export function QuantityStepper({ value = 1, unit = '\u00D7', prefix, min = 0, max = 99, step = 1, onChange, style }) {
  const set = v => onChange && onChange(Math.max(min, Math.min(max, Math.round(v * 10) / 10)));
  return (
    <span style={Object.assign({ display: 'inline-flex', alignItems: 'center', gap: 4, padding: 4, borderRadius: 'var(--radius-pill)', background: 'var(--surface-sunken)' }, style)}>
      <StepBtn icon={min === 0 && value - step <= min ? 'trash-2' : 'minus'} label="Less" onClick={() => set(value - step)} disabled={value <= min} />
      <span style={{ minWidth: 48, textAlign: 'center', font: '700 18px/24px var(--font-text)', color: 'var(--text-strong)', fontVariantNumeric: 'tabular-nums' }}>{prefix ? prefix + ' ' : ''}{value}{unit ? ' ' + unit : ''}</span>
      <StepBtn icon="plus" label="More" onClick={() => set(value + step)} disabled={value >= max} />
    </span>
  );
}
