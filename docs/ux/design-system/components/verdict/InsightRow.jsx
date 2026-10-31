import React from 'react';
import { Icon } from '../core/Icon.jsx';

// One plain-sentence finding from the user's own lists. Children may include <b> for the key fact.
export function InsightRow({ icon = 'sparkles', children, style }) {
  return (
    <div style={Object.assign({ display: 'flex', alignItems: 'flex-start', gap: 14, padding: '14px var(--row-padding-x)' }, style)}>
      <span style={{ width: 36, height: 36, borderRadius: '50%', background: 'var(--saving-soft)', color: 'var(--saving)', display: 'flex', alignItems: 'center', justifyContent: 'center', flexShrink: 0 }}><Icon name={icon} size={19} strokeWidth={2.25} /></span>
      <p style={{ margin: 0, paddingTop: 5, font: 'var(--type-body)', color: 'var(--text-strong)', textWrap: 'pretty' }}>{children}</p>
    </div>
  );
}
