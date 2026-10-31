import React from 'react';
import { Icon } from '../core/Icon.jsx';

export function SearchField({ value, placeholder = 'Search a product, e.g. semi-skimmed milk', onChange, onScan, style }) {
  return (
    <label style={Object.assign({ display: 'flex', alignItems: 'center', gap: 10, minHeight: 52, padding: '0 8px 0 16px', borderRadius: 'var(--radius-md)', background: 'var(--surface-sunken)', border: '1.5px solid var(--border-hairline)', color: 'var(--text-muted)' }, style)}>
      <Icon name="search" size={22} strokeWidth={2.25} />
      <input value={value} placeholder={placeholder} onChange={e => onChange && onChange(e.target.value)}
        style={{ flex: 1, minWidth: 0, border: 'none', outline: 'none', background: 'transparent', font: 'var(--type-body)', color: 'var(--text-strong)', padding: '13px 0' }} />
      {onScan ? <button type="button" aria-label="Scan a barcode" onClick={onScan} style={{ width: 44, height: 44, border: 'none', background: 'transparent', color: 'var(--text-link)', display: 'flex', alignItems: 'center', justifyContent: 'center', cursor: 'pointer' }}><Icon name="scan-barcode" size={22} /></button> : null}
    </label>
  );
}
