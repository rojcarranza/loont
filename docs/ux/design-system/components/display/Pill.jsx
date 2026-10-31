import React from 'react';
import { Icon } from '../core/Icon.jsx';

const TONES = {
  yes: { bg: 'var(--brand)', fg: 'var(--text-on-brand)', bd: 'var(--brand)' },
  no: { bg: 'var(--surface-card)', fg: 'var(--text-strong)', bd: 'var(--border-strong)' },
  neutral: { bg: 'var(--surface-sunken)', fg: 'var(--text-body)', bd: 'transparent' },
  outline: { bg: 'transparent', fg: 'var(--text-body)', bd: 'var(--border-default)' },
  saving: { bg: 'var(--saving-soft)', fg: 'var(--saving)', bd: 'transparent' },
  stale: { bg: 'var(--status-stale-bg)', fg: 'var(--status-stale-fg)', bd: 'transparent' },
  danger: { bg: 'var(--status-danger-bg)', fg: 'var(--status-danger-fg)', bd: 'transparent' },
  info: { bg: 'var(--status-info-bg)', fg: 'var(--status-info-fg)', bd: 'transparent' },
  brand: { bg: 'var(--brand-soft-strong)', fg: 'var(--leaf-700)', bd: 'transparent' }
};

export function Pill({ children, tone = 'neutral', size = 'md', icon, style }) {
  const t = TONES[tone] || TONES.neutral;
  const sm = size === 'sm';
  return (
    <span style={Object.assign({ display: 'inline-flex', alignItems: 'center', gap: 5, whiteSpace: 'nowrap', borderRadius: 'var(--radius-pill)',
      padding: sm ? '2px 9px' : '5px 12px', font: (sm ? '600 13px/18px' : '700 14px/20px') + ' var(--font-text)',
      background: t.bg, color: t.fg, border: '1.5px solid ' + t.bd }, style)}>
      {icon ? <Icon name={icon} size={sm ? 13 : 15} strokeWidth={2.5} /> : null}
      {children}
    </span>
  );
}
