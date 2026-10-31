function GroceriesScreen({ app }) {
  const { NavBar, GroupedSection, ListRow, Pill, Button } = window.LoontDesignSystem_9ff2fe;
  const pill = l => {
    if (l.verdict === 'reuse') return <Pill size="sm">Reuse</Pill>;
    return app.verdictFor(l.id) === 'yes' ? <Pill tone="yes" size="sm">Worth it: Dirk</Pill> : <Pill tone="no" size="sm">Not worth it</Pill>;
  };
  return (
    <Screen tab="groceries" onTab={app.tab} nav={<NavBar title="Groceries" trailing={<Button size="sm" icon="plus" onClick={() => app.openList('weekly')}>New list</Button>} />}>
      <GroupedSection footer="Tap a list to edit it, then ask “Is it worth it?”.">
        {window.LOONT_DATA.lists.map(l => <ListRow key={l.id} title={l.name} subtitle={l.count + ' items' + (l.when ? ' · ' + l.when : '')} trailing={pill(l)} onClick={() => app.openList(l.id)} />)}
      </GroupedSection>
    </Screen>
  );
}
window.GroceriesScreen = GroceriesScreen;
