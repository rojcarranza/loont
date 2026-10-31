function VerdictScreen({ app }) {
  const { ThresholdMeter, NavBar, PriceAge, VerdictCard, GroupedSection, StrategyRow, Button, Notice } = window.LoontDesignSystem_9ff2fe;
  const yes = app.verdictFor(app.listId) === 'yes';
  const nav = <NavBar variant="inline" title="Verdict" backLabel="List" onBack={app.back} trailing={<PriceAge label="prices" day="" time="06:10" />} />;
  if (yes) {
    return (
      <Screen nav={nav} footer={<><Button block icon="circle-check" onClick={() => app.openBuy('Dirk')}>Follow this verdict</Button><FootNote>Next: buy in the store or online. Counts in Insights.</FootNote></>}>
        <VerdictCard verdict="yes" instruction={<>Go to <b>Dirk</b> (Ferdinand Bolstraat).</>} detail={<>You save <b>€ 4.10</b> compared with Jumbo, your usual store. 1.9 km from you.</>} />
        <ChartCard><ThresholdMeter saving={4.1} threshold={app.threshold} store="Dirk" /></ChartCard>
        <Muted><b style={{ color: 'var(--text-strong)' }}>Why:</b> 16 of 18 items are cheaper, chicken breast is not comparable there, and Dirk is 0.8 km further than Jumbo.</Muted>
        <GroupedSection footer={'Splitting saves another € 1.30, under your € ' + app.threshold.toFixed(0) + ' threshold. Lidl: no prices.'}>
          <StrategyRow label="Everything at Dirk" total={54.2} recommended />
          <StrategyRow label="Everything at Jumbo" tag="usual" total={58.3} />
          <StrategyRow label="Dirk + Aldi, 2 stores" total={52.9} extra="+ 2.1 km" />
        </GroupedSection>
        <div style={{ display: 'flex', gap: 8 }}><Button variant="secondary" size="sm" trailingIcon="chevron-right" onClick={app.openCompare}>Compare per store</Button><Button variant="plain" size="sm" onClick={() => app.tab('settings')}>Settings</Button></div>
      </Screen>
    );
  }
  return (
    <Screen nav={nav} footer={<><Button block variant="secondary" trailingIcon="chevron-right" onClick={() => app.openBuy('Jumbo')}>Buy at Jumbo</Button><FootNote>Does not count as a saving in Insights</FootNote></>}>
      <VerdictCard verdict="no" instruction={<>Stay with <b>Jumbo</b>.</>} detail={app.listId === 'weekly' ? 'The cheapest other store (Dirk) is € 4.10 less, under your € ' + app.threshold.toFixed(0) + ' threshold, and 0.8 km further.' : 'The cheapest other store (Dirk) is € 1.20 less, under your € 3 threshold, and 3.4 km further.'} />
      <ChartCard><ThresholdMeter saving={app.listId === 'weekly' ? 4.1 : 1.2} threshold={app.listId === 'weekly' ? app.threshold : 3} store="Dirk" /></ChartCard>
      <Muted>No saving worth a trip today. Change your threshold in Settings.</Muted>
      <GroupedSection>
        <StrategyRow label="Everything at Jumbo" tag="usual" total={41.6} recommended />
        <StrategyRow label="Everything at Dirk" total={40.4} extra="+ 3.4 km" />
        <StrategyRow label="Jumbo + Dirk" total={39.9} extra="+ 3.4 km" />
      </GroupedSection>
      <Notice tone="stale" title="Prices out of date">Plus is from 3 days ago and is left out. Verdict based on 4 stores.</Notice>
      <div><Button variant="secondary" size="sm" trailingIcon="chevron-right" onClick={app.openCompare}>Compare per store</Button></div>
    </Screen>
  );
}
window.VerdictScreen = VerdictScreen;
