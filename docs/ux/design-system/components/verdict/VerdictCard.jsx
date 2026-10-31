import React from 'react';
import { Icon } from '../core/Icon.jsx';

// The screen the app exists for. "Worth it." and "Not worth it." carry the same size, weight and border.
export function VerdictCard({ verdict = 'yes', title, instruction, detail, style }) {
  const yes = verdict === 'yes';
  return (
    <section aria-live="polite" style={Object.assign({ borderRadius: 'var(--radius-xl)', border: 'var(--border-w-verdict) solid ' + (yes ? 'var(--verdict-yes-border)' : 'var(--verdict-no-border)'), background: yes ? 'var(--verdict-yes-bg)' : 'var(--verdict-no-bg)', padding: '22px 22px 24px', display: 'flex', flexDirection: 'column', gap: 10 }, style)}>
      <span style={{ width: 44, height: 44, borderRadius: '50%', display: 'flex', alignItems: 'center', justifyContent: 'center', background: yes ? 'var(--brand)' : 'var(--surface-inverse)', color: yes ? 'var(--text-on-brand)' : 'var(--text-on-inverse)' }}>
        <Icon name={yes ? 'check' : 'house'} size={24} strokeWidth={2.75} />
      </span>
      <h2 style={{ margin: 0, font: 'var(--type-verdict)', letterSpacing: 'var(--tracking-display)', color: yes ? 'var(--verdict-yes-fg)' : 'var(--verdict-no-fg)' }}>{title || (yes ? 'Worth it.' : 'Not worth it.')}</h2>
      {instruction ? <p style={{ margin: 0, font: '600 22px/28px var(--font-text)', color: 'var(--text-strong)', textWrap: 'pretty' }}>{instruction}</p> : null}
      {detail ? <p style={{ margin: 0, font: 'var(--type-callout)', color: 'var(--text-body)', textWrap: 'pretty' }}>{detail}</p> : null}
    </section>
  );
}
