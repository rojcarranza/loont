import React, { useState } from 'react';
import { Icon } from './Icon.jsx';

const TONES = {
  plain: { bg: 'transparent', fg: 'var(--text-link)', pressed: 'var(--surface-pressed)' },
  filled: { bg: 'var(--brand)', fg: 'var(--text-on-brand)', pressed: 'var(--brand-pressed)' },
  tonal: { bg: 'var(--brand-soft-strong)', fg: 'var(--leaf-700)', pressed: 'var(--leaf-200)' },
  neutral: { bg: 'var(--surface-sunken)', fg: 'var(--text-strong)', pressed: 'var(--surface-pressed)' }
};

export function IconButton({ icon, label, tone = 'plain', size = 48, iconSize, disabled = false, onClick, style }) {
  const [pressed, setPressed] = useState(false);
  const t = TONES[tone] || TONES.plain;
  return (
    <button type="button" aria-label={label} title={label} disabled={disabled} onClick={onClick}
      onPointerDown={() => setPressed(true)} onPointerUp={() => setPressed(false)} onPointerLeave={() => setPressed(false)}
      style={Object.assign({ width: size, height: size, borderRadius: 'var(--radius-pill)', border: 'none', display: 'inline-flex', alignItems: 'center', justifyContent: 'center',
        background: pressed ? t.pressed : t.bg, color: t.fg, cursor: 'pointer', opacity: disabled ? 0.4 : 1, padding: 0,
        transform: pressed ? 'scale(.94)' : 'none', transition: 'transform var(--dur-fast) var(--ease-standard)', WebkitTapHighlightColor: 'transparent' }, style)}>
      <Icon name={icon} size={iconSize || Math.round(size * 0.5)} strokeWidth={2.25} />
    </button>
  );
}
