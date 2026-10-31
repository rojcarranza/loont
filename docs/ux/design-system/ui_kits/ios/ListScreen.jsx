function ListScreen({ app }) {
  const { NavBar, IconButton, SearchField, GroupedSection, ListRow, MatchDot, QuantityStepper, Pill, Button, Sheet } = window.LoontDesignSystem_9ff2fe;
  const list = window.LOONT_DATA.lists.find(l => l.id === app.listId) || window.LOONT_DATA.lists[0];
  const [items, setItems] = React.useState(window.LOONT_DATA.items);
  const [q, setQ] = React.useState('');
  const [edit, setEdit] = React.useState(null);
  const cur = items.find(i => i.id === edit);
  const setQty = (id, v) => setItems(items.map(i => i.id === id ? Object.assign({}, i, { qty: v }) : i));
  return (
    <Screen nav={<NavBar variant="inline" title={list.name} backLabel="Groceries" onBack={app.back} trailing={<IconButton icon="share" label="Share list" size={44} />} />}
      footer={<Button block onClick={() => app.openVerdict(list.id)}>Is it worth it?</Button>}>
      <SearchField value={q} onChange={setQ} onScan={() => {}} />
      <GroupedSection footer="18 items · 16 comparable · 1 substitute · 1 not">
        {items.filter(i => !q || i.name.toLowerCase().includes(q.toLowerCase())).map(i => (
          <ListRow key={i.id} leading={<MatchDot match={i.match} />} title={i.name}
            subtitle={i.locked ? <span style={{ display: 'inline-flex', marginTop: 4 }}><Pill size="sm" icon="lock">brand locked</Pill></span> : i.nl}
            trailing={<span style={{ font: '700 17px/22px var(--font-text)', color: 'var(--text-strong)', padding: '6px 12px', borderRadius: 999, background: 'var(--surface-sunken)', fontVariantNumeric: 'tabular-nums' }}>{i.qty} {i.unit}</span>}
            accessory="none" onClick={() => i.id === 'pb' ? app.openItem() : setEdit(i.id)} />
        ))}
      </GroupedSection>
      <Sheet open={!!cur} title={cur ? cur.name : ''} onClose={() => setEdit(null)}>
        {cur ? <>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}><span style={{ font: 'var(--type-body)', color: 'var(--text-strong)' }}>Quantity</span><QuantityStepper value={cur.qty} unit={cur.unit} step={cur.step || 1} min={0} onChange={v => setQty(cur.id, v)} /></div>
          <Button block onClick={() => setEdit(null)}>Done</Button>
        </> : null}
      </Sheet>
    </Screen>
  );
}
window.ListScreen = ListScreen;
