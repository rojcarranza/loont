import React from 'react';
import { Icon } from '../core/Icon.jsx';

// Every price shows its age. Fresh = quiet grey; stale (> 48 h) = amber with the date.
export function PriceAge({ time = '06:10', label = 'Prices', day = 'today', stale = false, staleText, style }) {
  if (stale) {
    return (
      <span style={Object.assign({ display: 'inline-flex', alignItems: 'center', gap: 6, font: '700 13px/18px var(--font-text)', color: 'var(--status-stale-fg)', background: 'var(--status-stale-bg)', borderRadius: 'var(--radius-pill)', padding: '3px 10px' }, style)}>
        <Icon name="triangle-alert" size={14} strokeWidth={2.5} />{staleText || 'Stale'}
      </span>
    );
  }
  return (
    <span style={Object.assign({ display: 'inline-flex', alignItems: 'center', gap: 5, font: '500 14px/20px var(--font-text)', color: 'var(--text-muted)', fontVariantNumeric: 'tabular-nums' }, style)}>
      <Icon name="clock" size={14} strokeWidth={2.25} />{label} {day} {time}
    </span>
  );
}
