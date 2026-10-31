function BuyScreen({ app }) {
  const { NavBar, GroupedSection, ListRow, Button, CheckRow, Pill } = window.LoontDesignSystem_9ff2fe;
  const s = app.buyStore;
  const isDirk = s === 'Dirk';
  const [checklist, setChecklist] = React.useState(false);
  const [ticks, setTicks] = React.useState({ milk: true });
  const items = window.LOONT_DATA.items;
  const done = Object.values(ticks).filter(Boolean).length;
  if (checklist) {
    return (
      <Screen nav={<NavBar variant="inline" title="Checklist" backLabel={'Buy at ' + s} onBack={() => setChecklist(false)} trailing={<Pill size="sm" tone="brand">{done} of {items.length}</Pill>} />}
        footer={<Button block variant="tonal" onClick={() => setChecklist(false)}>Back to Buy</Button>}>
        <GroupedSection footer="Works without reception.">{items.map(i => <CheckRow key={i.id} label={i.name} detail={i.qty + ' ' + i.unit} checked={!!ticks[i.id]} onChange={v => setTicks(Object.assign({}, ticks, { [i.id]: v }))} />)}</GroupedSection>
      </Screen>
    );
  }
  return (
    <Screen nav={<NavBar variant="inline" title={'Buy at ' + s} backLabel="Verdict" onBack={app.back} />}
      footer={<><Button block icon="check" onClick={() => app.done(isDirk)}>{'Done, I bought at ' + s}</Button><FootNote>{isDirk ? 'Counts € 4.10 in Insights' : 'Does not count as a saving in Insights'}</FootNote></>}>
      <Muted>Weekly groceries · 18 items{isDirk ? ' · you save € 4.10 compared with Jumbo' : ''}</Muted>
      <GroupedSection header="In the store" footer="Tick items off in the aisle; works without reception.">
        <ListRow leading="store" title={isDirk ? 'Dirk Ferdinand Bolstraat 1' : 'Jumbo Ceintuurbaan 120'} subtitle={(isDirk ? '1.9 km' : '1.1 km') + ' · open until 21:00'} accessory="none" />
        <div style={{ display: 'grid', gap: 10, padding: '4px 16px 16px' }}>
          <Button variant="secondary" size="md" icon="map-pin">Open in Maps</Button>
          <Button size="md" icon="list-checks" onClick={() => setChecklist(true)}>Start checklist</Button>
        </div>
      </GroupedSection>
      <GroupedSection header="Online" footer={isDirk ? 'Opens Dirk’s own shop; you pay there. Chicken breast and eggs are not sold online at Dirk: buy those in store.' : 'Opens Jumbo’s own shop; you pay there.'}>
        <ListRow leading="globe" title={isDirk ? 'dirk.nl' : 'jumbo.com'} subtitle={(isDirk ? '16 of 18' : '18 of 18') + ' items available online · delivery or pick-up'} accessory="none" />
        <div style={{ padding: '4px 16px 16px' }}><Button variant="tonal" size="md" block trailingIcon="external-link">{'Open ' + (isDirk ? 'dirk.nl' : 'jumbo.com') + ' with my list'}</Button></div>
      </GroupedSection>
      <Muted style={{ font: 'var(--type-footnote)', padding: '0 4px' }}>Loont never takes a payment or stores a card.</Muted>
    </Screen>
  );
}
window.BuyScreen = BuyScreen;
