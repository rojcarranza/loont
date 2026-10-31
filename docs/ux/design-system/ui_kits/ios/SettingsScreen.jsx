function SettingsScreen({ app }) {
  const { NavBar, GroupedSection, ListRow, QuantityStepper } = window.LoontDesignSystem_9ff2fe;
  const [maxStores, setMaxStores] = React.useState(2);
  return (
    <Screen tab="settings" onTab={app.tab} nav={<NavBar title="Settings" />}>
      <GroupedSection header="Stores">
        <ListRow leading="store" title="Usual store" value={app.usual} onClick={() => {}} />
        <ListRow leading="locate-fixed" title="Where you leave from" value="Current location" onClick={() => {}} />
        <ListRow leading="house" title="Home address" value="Keizersgracht 1" onClick={() => {}} />
        <ListRow leading="map-pin" title="Stores near you" value="5 found" onClick={() => {}} />
      </GroupedSection>
      <GroupedSection header="When a trip is worth it" footer="A different store only wins when it saves at least this much.">
        <ListRow leading="euro" leadingTone="saving" title="Worth it from" accessory="none" trailing={<QuantityStepper value={app.threshold} prefix="€" unit="" min={1} max={10} step={1} onChange={app.setThreshold} />} />
        <ListRow leading="route" leadingTone="saving" title="Max stores per trip" accessory="none" trailing={<QuantityStepper value={maxStores} unit="" min={1} max={3} onChange={setMaxStores} />} />
      </GroupedSection>
      <GroupedSection header="App">
        <ListRow leading="languages" leadingTone="neutral" title="Language" value="English · Dutch coming" onClick={() => {}} />
        <ListRow leading="credit-card" leadingTone="neutral" title="Loyalty cards (later)" accessory="none" disabled />
        <ListRow leading="info" leadingTone="neutral" title="About prices and sources" onClick={() => {}} />
        <ListRow leading="refresh-cw" leadingTone="neutral" title="Show set-up again" onClick={app.restart} />
      </GroupedSection>
    </Screen>
  );
}
window.SettingsScreen = SettingsScreen;
