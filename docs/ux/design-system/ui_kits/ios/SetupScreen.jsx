function SetupScreen({ app }) {
  const { Wordmark, GroupedSection, ChoiceRow, Button, ListRow } = window.LoontDesignSystem_9ff2fe;
  const [store, setStore] = React.useState('Jumbo');
  const [from, setFrom] = React.useState('current');
  const [more, setMore] = React.useState(false);
  const chains = more ? ['Jumbo', 'Albert Heijn', 'Dirk', 'Plus', 'Aldi', 'Lidl'] : ['Jumbo', 'Albert Heijn'];
  return (
    <Screen footer={<><Button block onClick={() => app.finishSetup(store)}>Done</Button><FootNote>No account needed. Lists stay on your iPhone and in your own iCloud.</FootNote></>}>
      <div style={{ display: 'flex', flexDirection: 'column', gap: 12, paddingTop: 16 }}>
        <Wordmark size={44} />
        <h1 style={{ margin: 0, font: 'var(--type-large-title)', letterSpacing: 'var(--tracking-display)', color: 'var(--text-strong)' }}>Welcome to Loont</h1>
        <Muted style={{ font: 'var(--type-body)' }}>Loont tells you whether another supermarket, or an extra trip, is worth it.</Muted>
      </div>
      <GroupedSection header="Where do you usually shop?">
        {chains.map(c => <ChoiceRow key={c} label={c} selected={store === c} onSelect={() => setStore(c)} />)}
        {!more ? <ListRow title="Dirk · Plus · Aldi · Lidl" subtitle="Show more stores" onClick={() => setMore(true)} /> : null}
      </GroupedSection>
      <GroupedSection header="Where do you leave from?" footer="Your location stays on your iPhone; it is only used to find stores near you.">
        <ChoiceRow icon="locate-fixed" label="Use my current location" detail="Auto-detected" selected={from === 'current'} onSelect={() => setFrom('current')} />
        <ChoiceRow icon="house" label="Home" detail="Keizersgracht 1" selected={from === 'home'} onSelect={() => setFrom('home')} />
      </GroupedSection>
    </Screen>
  );
}
window.SetupScreen = SetupScreen;
