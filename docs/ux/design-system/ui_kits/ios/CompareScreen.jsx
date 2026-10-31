function CompareScreen({ app }) {
  const { NavBar, StoreBars, Segmented, Button } = window.LoontDesignSystem_9ff2fe;
  const [mode, setMode] = React.useState('all');
  const stores = window.LOONT_DATA.stores.filter(s => mode === 'all' || (!s.partial && !s.noPrices));
  return (
    <Screen nav={<NavBar variant="inline" title="Per store" backLabel="Verdict" onBack={app.back} trailing={<span style={{ font: 'var(--type-footnote)', color: 'var(--text-muted)' }}>18 items</span>} />}>
      <Segmented options={[{ value: 'all', label: 'All totals' }, { value: 'full', label: 'Full totals only' }]} value={mode} onChange={setMode} />
      <ChartCard caption="* incomplete: not every item comparable. Prices from today 06:10; Plus from yesterday.">
        <StoreBars usual="Jumbo" baseline={40} stores={stores} />
      </ChartCard>
      <div><Button variant="secondary" size="sm" trailingIcon="chevron-right" onClick={app.openItem}>Per item</Button></div>
    </Screen>
  );
}
window.CompareScreen = CompareScreen;
