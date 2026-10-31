function ItemScreen({ app }) {
  const { NavBar, GroupedSection, ListRow, Switch, Pill, Button } = window.LoontDesignSystem_9ff2fe;
  const formatEuro = window.formatEuro;
  const [locked, setLocked] = React.useState(true);
  const tierPill = m => m.tier === 'exact' ? <Pill size="sm" tone="brand">exact</Pill> : m.tier === 'substitute' ? <Pill size="sm" tone="info">substitute</Pill> : <Pill size="sm" tone="danger">not found</Pill>;
  return (
    <Screen nav={<NavBar variant="inline" title="Peanut butter 350 g" backLabel="Back" onBack={app.back} />}
      footer={<div style={{ display: 'flex', gap: 10 }}><Button variant="secondary" size="md" style={{ flex: 1 }}>Choose another product</Button><Button variant="danger" size="md" icon="trash-2">Remove</Button></div>}>
      <GroupedSection footer="With the lock on, substitutes are left out of every total.">
        <ListRow leading="lock" title="This brand only (Calvé)" accessory="none" trailing={<Switch checked={locked} onChange={setLocked} label="This brand only" />} />
      </GroupedSection>
      <GroupedSection header="Match per store" footer="Confidence: high at Jumbo, Dirk, AH (same barcode). Prices from today 06:10.">
        {window.LOONT_DATA.pbMatches.map(m => {
          const excluded = m.tier === 'substitute' && locked;
          return <ListRow key={m.chain} title={m.chain} accessory="none" disabled={m.tier === 'not found'}
            subtitle={<span style={{ display: 'flex', flexWrap: 'wrap', gap: 6, alignItems: 'center', marginTop: 3 }}>{m.product}{tierPill(m)}{excluded ? <span>excluded by the brand lock</span> : null}</span>}
            trailing={m.price ? <span style={{ textAlign: 'right', opacity: excluded ? 0.45 : 1 }}><span style={{ display: 'block', font: '700 18px/24px var(--font-text)', color: 'var(--text-strong)', fontVariantNumeric: 'tabular-nums', textDecoration: excluded ? 'line-through' : 'none' }}>{formatEuro(m.price)}</span>{m.unit ? <span style={{ font: 'var(--type-footnote)', color: 'var(--text-muted)' }}>{m.unit}</span> : null}</span> : <span style={{ color: 'var(--text-faint)' }}>—</span>} />;
        })}
      </GroupedSection>
    </Screen>
  );
}
window.ItemScreen = ItemScreen;
