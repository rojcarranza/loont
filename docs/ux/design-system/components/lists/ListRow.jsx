import React, { useState } from 'react';
import { Icon } from '../core/Icon.jsx';

// Generic tappable row. leading: an icon name (shown in a tinted tile) or any node.
export function ListRow({ title, subtitle, leading, leadingTone = 'brand', value, trailing, accessory = 'chevron', onClick, destructive = false, disabled = false, style }) {
  const [pressed, setPressed] = useState(false);
  const tiles = { brand: ['var(--brand-soft-strong)', 'var(--leaf-700)'], neutral: ['var(--surface-sunken)', 'var(--text-body)'], saving: ['var(--saving-soft)', 'var(--saving)'] };
  const tile = tiles[leadingTone] || tiles.brand;
  const Tag = onClick ? 'button' : 'div';
  return (
    <Tag type={onClick ? 'button' : undefined} onClick={disabled ? undefined : onClick}
      onPointerDown={() => onClick && setPressed(true)} onPointerUp={() => setPressed(false)} onPointerLeave={() => setPressed(false)}
      style={Object.assign({ display: 'flex', alignItems: 'center', gap: 14, width: '100%', minHeight: 'var(--row-min-h)', padding: '10px var(--row-padding-x)', border: 'none', background: pressed ? 'var(--surface-pressed)' : 'transparent', textAlign: 'left', cursor: onClick && !disabled ? 'pointer' : 'default', opacity: disabled ? 0.45 : 1, font: 'inherit' }, style)}>
      {typeof leading === 'string' ? <span style={{ width: 36, height: 36, borderRadius: 10, background: tile[0], color: tile[1], display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0 }}><Icon name={leading} size={20} strokeWidth={2.25} /></span> : leading || null}
      <span style={{ flex: 1, minWidth: 0 }}>
        <span style={{ display: 'block', font: 'var(--type-body)', fontWeight: 600, color: destructive ? 'var(--status-danger-fg)' : 'var(--text-strong)', textWrap: 'pretty' }}>{title}</span>
        {subtitle ? <span style={{ display: 'block', font: 'var(--type-footnote)', color: 'var(--text-muted)', marginTop: 1 }}>{subtitle}</span> : null}
      </span>
      {value != null ? <span style={{ font: 'var(--type-callout)', color: 'var(--text-muted)', textAlign: 'right' }}>{value}</span> : null}
      {trailing || null}
      {accessory === 'chevron' && onClick ? <span style={{ color: 'var(--text-faint)' }}><Icon name="chevron-right" size={20} strokeWidth={2.5} /></span> : null}
    </Tag>
  );
}
