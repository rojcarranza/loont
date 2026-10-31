import React from 'react';

// iOS inset-grouped section: optional header and footer, white rounded card, hairline dividers between rows.
export function GroupedSection({ header, footer, children, inset = 16, style }) {
  const rows = React.Children.toArray(children).filter(Boolean);
  return (
    <section style={Object.assign({ display: 'flex', flexDirection: 'column', gap: 8 }, style)}>
      {header ? <h3 style={{ margin: '0 ' + inset + 'px', font: '700 14px/20px var(--font-text)', letterSpacing: 'var(--tracking-caps)', textTransform: 'uppercase', color: 'var(--text-muted)' }}>{header}</h3> : null}
      <div style={{ background: 'var(--surface-card)', borderRadius: 'var(--radius-lg)', boxShadow: 'var(--shadow-card)', overflow: 'hidden' }}>
        {rows.map((r, i) => <div key={i} style={{ borderTop: i ? '1px solid var(--border-hairline)' : 'none', marginLeft: i ? 0 : 0 }}>{r}</div>)}
      </div>
      {footer ? <p style={{ margin: '0 ' + inset + 'px', font: 'var(--type-footnote)', color: 'var(--text-muted)', textWrap: 'pretty' }}>{footer}</p> : null}
    </section>
  );
}
