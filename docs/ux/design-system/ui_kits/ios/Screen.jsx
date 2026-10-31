// Screen shell: status-bar inset, nav, scroll body, sticky footer CTA, optional tab bar.
function Screen({ nav, children, footer, tab, onTab }) {
  const { TabBar } = window.LoontDesignSystem_9ff2fe;
  return (
    <div style={{ position: 'relative', height: '100%', display: 'flex', flexDirection: 'column', background: 'var(--bg-app)', fontFamily: 'var(--font-text)' }}>
      <div style={{ height: 54, flexShrink: 0 }}></div>
      {nav}
      <div style={{ flex: 1, overflowY: 'auto', padding: '4px var(--screen-margin) ' + (tab ? 110 : 24) + 'px', display: 'grid', gridTemplateColumns: 'minmax(0,1fr)', alignContent: 'start', gap: 24 }}>{children}</div>
      {footer ? <div style={{ flexShrink: 0, padding: '12px var(--screen-margin) 34px', background: 'var(--bg-app)', borderTop: '1px solid var(--border-hairline)', display: 'flex', flexDirection: 'column', gap: 8 }}>{footer}</div> : null}
      {tab ? <TabBar value={tab} onChange={onTab} style={{ position: 'absolute', left: 0, right: 0, bottom: 0, zIndex: 10 }} /> : null}
    </div>
  );
}
function FootNote({ children }) {
  return <p style={{ margin: 0, textAlign: 'center', font: 'var(--type-footnote)', color: 'var(--text-muted)', textWrap: 'pretty' }}>{children}</p>;
}
function Muted({ children, style }) {
  return <p style={Object.assign({ margin: 0, font: 'var(--type-callout)', color: 'var(--text-muted)', textWrap: 'pretty' }, style)}>{children}</p>;
}
function ChartCard({ title, caption, children }) {
  return (
    <section style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
      {title ? <h3 style={{ margin: '0 16px', font: '700 14px/20px var(--font-text)', letterSpacing: 'var(--tracking-caps)', textTransform: 'uppercase', color: 'var(--text-muted)' }}>{title}</h3> : null}
      <div style={{ background: 'var(--surface-card)', borderRadius: 'var(--radius-lg)', boxShadow: 'var(--shadow-card)', padding: '18px 16px' }}>{children}</div>
      {caption ? <p style={{ margin: '0 16px', font: 'var(--type-footnote)', color: 'var(--text-muted)', textWrap: 'pretty' }}>{caption}</p> : null}
    </section>
  );
}
Object.assign(window, { Screen, FootNote, Muted, ChartCard });
