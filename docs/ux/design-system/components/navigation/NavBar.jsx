import React from 'react';
import { Icon } from '../core/Icon.jsx';

// large: big left-aligned title (tab roots). inline: back button + centred title (pushed screens).
export function NavBar({ title, variant = 'large', backLabel, onBack, trailing, subtitle, style }) {
  if (variant === 'inline') {
    return (
      <header style={Object.assign({ display: 'grid', gridTemplateColumns: '1fr auto 1fr', alignItems: 'center', minHeight: 'var(--navbar-h)', padding: '0 8px' }, style)}>
        <span>{onBack ? <button type="button" onClick={onBack} style={{ display: 'inline-flex', alignItems: 'center', gap: 2, minHeight: 44, padding: '0 8px 0 2px', border: 'none', background: 'transparent', color: 'var(--text-link)', font: '600 17px/22px var(--font-text)', cursor: 'pointer' }}><Icon name="chevron-left" size={26} strokeWidth={2.5} />{backLabel || 'Back'}</button> : null}</span>
        <span style={{ font: '700 17px/22px var(--font-text)', color: 'var(--text-strong)', textAlign: 'center', whiteSpace: 'nowrap' }}>{title}</span>
        <span style={{ display: 'flex', justifyContent: 'flex-end', alignItems: 'center', gap: 4, paddingRight: 8 }}>{trailing}</span>
      </header>
    );
  }
  return (
    <header style={Object.assign({ padding: '6px var(--screen-margin) 10px' }, style)}>
      <div style={{ display: 'flex', justifyContent: 'flex-end', alignItems: 'center', minHeight: trailing ? 44 : 12, gap: 4 }}>{trailing}</div>
      <h1 style={{ margin: 0, font: 'var(--type-large-title)', letterSpacing: 'var(--tracking-display)', color: 'var(--text-strong)' }}>{title}</h1>
      {subtitle ? <p style={{ margin: '4px 0 0', font: 'var(--type-callout)', color: 'var(--text-muted)' }}>{subtitle}</p> : null}
    </header>
  );
}
