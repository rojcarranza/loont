function LoontApp() {
  const saved = JSON.parse(localStorage.getItem('loont-kit') || 'null');
  const [stack, setStack] = React.useState(saved ? saved.stack : ['setup']);
  const [tabRoot, setTabRoot] = React.useState(saved ? saved.tabRoot : 'insights');
  const [listId, setListId] = React.useState(saved ? saved.listId : 'weekly');
  const [buyStore, setBuyStore] = React.useState('Dirk');
  const [threshold, setThreshold] = React.useState(3);
  const [money, setMoney] = React.useState({ saved: 23.4, allTime: 41.15, followed: 4 });
  React.useEffect(() => { localStorage.setItem('loont-kit', JSON.stringify({ stack, tabRoot, listId })); }, [stack, tabRoot, listId]);
  const push = s => setStack(st => st.concat(s));
  const app = {
    listId, buyStore, threshold, setThreshold, usual: 'Jumbo',
    saved: money.saved, allTime: money.allTime, followed: money.followed,
    verdictFor: id => id === 'monthly' ? 'no' : (4.1 >= threshold ? 'yes' : 'no'),
    finishSetup: () => { setTabRoot('insights'); setStack(['insights']); },
    tab: t => { setTabRoot(t); setStack([t]); },
    back: () => setStack(st => st.length > 1 ? st.slice(0, -1) : st),
    openList: id => { setListId(id === 'last' ? 'weekly' : id); if (tabRoot !== 'groceries') { setTabRoot('groceries'); setStack(['groceries', 'list']); } else push('list'); },
    openVerdict: id => { setListId(id); if (stack[stack.length - 1] === 'list') push('verdict'); else { setTabRoot('groceries'); setStack(['groceries', 'list', 'verdict']); } },
    openBuy: s => { setBuyStore(s); push('buy'); },
    openCompare: () => push('compare'),
    openItem: () => push('item'),
    done: counts => { if (counts) setMoney(m => ({ saved: m.saved + 4.1, allTime: m.allTime + 4.1, followed: m.followed + 1 })); setTabRoot('insights'); setStack(['insights']); },
    restart: () => setStack(['setup'])
  };
  const top = stack[stack.length - 1];
  const SCREENS = { setup: SetupScreen, insights: InsightsScreen, groceries: GroceriesScreen, settings: SettingsScreen, list: ListScreen, verdict: VerdictScreen, buy: BuyScreen, compare: CompareScreen, item: ItemScreen };
  const S = SCREENS[top] || InsightsScreen;
  return <S key={top + listId + buyStore} app={app} />;
}
window.LoontApp = LoontApp;
