import React, { useState } from 'react';
import { Icon } from './Icon.jsx';

const SIZES = {
  lg: { height: 'var(--control-h-lg)', padding: '0 24px', font: 'var(--weight-bold) 18px/24px var(--font-text)', icon: 22, radius: 'var(--radius-md)' },
  md: { height: 'var(--control-h-md)', padding: '0 20px', font: 'var(--weight-semibold) 17px/22px var(--font-text)', icon: 20, radius: 'var(--radius-md)' },
  sm: { height: 'var(--control-h-sm)', padding: '0 14px', font: 'var(--weight-semibold) 15px/20px var(--font-text)', icon: 18, radius: 'var(--radius-pill)' }
};
const VARIANTS = {
  primary: { background: 'var(--brand)', color: 'var(--text-on-brand)', border: '2px solid var(--brand)', pressed: 'var(--brand-pressed)' },
  secondary: { background: 'var(--surface-card)', color: 'var(--text-strong)', border: '2px solid var(--border-strong)', pressed: 'var(--surface-pressed)' },
  tonal: { background: 'var(--brand-soft-strong)', color: 'var(--leaf-700)', border: '2px solid transparent', pressed: 'var(--leaf-200)' },
  plain: { background: 'transparent', color: 'var(--text-link)', border: '2px solid transparent', pressed: 'var(--surface-pressed)' },
  danger: { background: 'var(--surface-card)', color: 'var(--status-danger-fg)', border: '2px solid var(--status-danger-fg)', pressed: 'var(--status-danger-bg)' }
};

export function Button({ children, variant = 'primary', size = 'lg', block = false, icon, trailingIcon, disabled = false, onClick, type = 'button', style }) {
  const [pressed, setPressed] = useState(false);
  const s = SIZES[size] || SIZES.lg;
  const v = VARIANTS[variant] || VARIANTS.primary;
  return (
    <button type={type} disabled={disabled} onClick={onClick}
      onPointerDown={() => setPressed(true)} onPointerUp={() => setPressed(false)} onPointerLeave={() => setPressed(false)}
      style={Object.assign({
        display: block ? 'flex' : 'inline-flex', width: block ? '100%' : undefined, alignItems: 'center', justifyContent: 'center', gap: 8,
        minHeight: s.height, padding: s.padding, font: s.font, borderRadius: s.radius, border: v.border,
        background: pressed && !disabled ? v.pressed : v.background, color: v.color,
        cursor: disabled ? 'default' : 'pointer', opacity: disabled ? 0.4 : 1,
        transform: pressed && !disabled ? 'scale(var(--press-scale))' : 'none',
        transition: 'transform var(--dur-fast) var(--ease-standard), background var(--dur-fast)',
        WebkitTapHighlightColor: 'transparent', textAlign: 'center'
      }, style)}>
      {icon ? <Icon name={icon} size={s.icon} strokeWidth={2.25} /> : null}
      <span>{children}</span>
      {trailingIcon ? <Icon name={trailingIcon} size={s.icon} strokeWidth={2.25} /> : null}
    </button>
  );
}
