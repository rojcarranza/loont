function InsightsScreen({ app }) {
  const { SavingsBars, WeekStrip, NavBar, SavingsHero, GroupedSection, InsightRow, ListRow, Pill, PriceAge } = window.LoontDesignSystem_9ff2fe;
  const formatEuro = window.formatEuro;
  const latest = app.verdictFor('weekly');
  return (
    <Screen tab="insights" onTab={app.tab} nav={<NavBar title="Insights" />}>
      <SavingsHero amount={app.saved} caption={app.followed + ' verdicts followed · compared with Jumbo, your usual store'} />
      <ChartCard title="Saved per verdict this month" caption="Counts only verdicts you marked Done on the Buy screen.">
        <SavingsBars height={90} data={app.followed > 4 ? window.LOONT_DATA.savedPerVerdict.concat([{ label: 'Today', value: 4.1 }]) : window.LOONT_DATA.savedPerVerdict} />
      </ChartCard>
      <ChartCard title="Cheapest for your weekly shop" caption="Green: another store beat Jumbo, your usual store, that week.">
        <WeekStrip usual="Jumbo" weeks={window.LOONT_DATA.weeklyCheapest} />
      </ChartCard>
      <GroupedSection header="What your lists say">
        <InsightRow icon="store"><b>Dirk</b> was cheapest for your weekly shop 3 of the last 4 weeks.</InsightRow>
        <InsightRow icon="badge-check"><b>Jumbo</b>, your usual store, is cheapest for 2 of your 18 regulars.</InsightRow>
        <InsightRow icon="tag">Peanut butter is <b>{formatEuro(0.4)} cheaper</b> at Dirk than at Jumbo this week.</InsightRow>
      </GroupedSection>
      <GroupedSection>
        <ListRow title="Latest verdict · Weekly groceries" subtitle="today" trailing={latest === 'yes' ? <Pill tone="yes" size="sm">Worth it: Dirk</Pill> : <Pill tone="no" size="sm">Not worth it</Pill>} onClick={() => app.openVerdict('weekly')} />
        <ListRow title="All followed verdicts" subtitle={'since September ' + formatEuro(app.allTime)} onClick={() => {}} />
      </GroupedSection>
      <div style={{ display: 'flex', flexWrap: 'wrap', gap: 8, alignItems: 'center', padding: '0 4px' }}>
        <PriceAge label="Prices from" day="today" time="06:10" /><span style={{ font: 'var(--type-footnote)', color: 'var(--text-muted)' }}>· Lidl: no prices</span>
      </div>
    </Screen>
  );
}
window.InsightsScreen = InsightsScreen;
