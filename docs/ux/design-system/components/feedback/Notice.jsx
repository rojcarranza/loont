import React from 'react';
import { Icon } from '../core/Icon.jsx';
import { Button } from '../core/Button.jsx';

const TONES = {
  info: { bg: 'var(--status-info-bg)', fg: 'var(--status-info-fg)', icon: 'info' },
  stale: { bg: 'var(--status-stale-bg)', fg: 'var(--status-stale-fg)', icon: 'triangle-alert' },
  offline: { bg: 'var(--surface-sunken)', fg: 'var(--text-body)', icon: 'wifi-off' },
  danger: { bg: 'var(--status-danger-bg)', fg: 'var(--status-danger-fg)', icon: 'circle-slash' }
};

// Edge-state card shown inside a screen: no prices yet, prices out of date, too few to compare.
export function Notice({ tone = 'info', title, children, actionLabel, onAction, icon, style }) {
  const t = TONES[tone] || TONES.info;
  return (
    <section style={Object.assign({ display: 'flex', gap: 14, padding: 18, borderRadius: 'var(--radius-lg)', background: t.bg }, style)}>
      <span style={{ color: t.fg, flexShrink: 0, paddingTop: 1 }}><Icon name={icon || t.icon} size={24} strokeWidth={2.25} /></span>
      <div style={{ display: 'flex', flexDirection: 'column', gap: 6, minWidth: 0, alignItems: 'flex-start' }}>
        {title ? <h4 style={{ margin: 0, font: 'var(--type-headline)', fontWeight: 700, color: 'var(--text-strong)' }}>{title}</h4> : null}
        <p style={{ margin: 0, font: 'var(--type-callout)', color: 'var(--text-body)', textWrap: 'pretty' }}>{children}</p>
        {actionLabel ? <Button variant="secondary" size="sm" onClick={onAction} style={{ marginTop: 6 }}>{actionLabel}</Button> : null}
      </div>
    </section>
  );
}
