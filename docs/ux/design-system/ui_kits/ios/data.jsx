window.formatEuro = amount => '\u20AC\u00A0' + Number(amount).toFixed(2);
// Sample data, copy verbatim from docs/ux/wireframes-v1.html
const LOONT_DATA = {
  usual: 'Jumbo',
  priceTime: '06:10',
  lists: [
    { id: 'weekly', name: 'Weekly groceries', count: 18, when: 'today', verdict: 'yes', store: 'Dirk' },
    { id: 'monthly', name: 'Monthly stock-up', count: 9, when: 'Saturday', verdict: 'no', store: 'Jumbo' },
    { id: 'last', name: 'Last week', count: 17, when: '', verdict: 'reuse' }
  ],
  items: [
    { id: 'milk', name: 'Semi-skimmed milk 1 L', nl: 'Halfvolle melk', match: 'exact', qty: 2, unit: '\u00D7' },
    { id: 'bananas', name: 'Bananas', nl: 'Bananen', match: 'exact', qty: 1, unit: 'kg', step: 0.5 },
    { id: 'pb', name: 'Peanut butter 350 g', nl: 'Pindakaas', match: 'substitute', qty: 1, unit: '\u00D7', locked: true },
    { id: 'eggs', name: 'Eggs, 10', nl: 'Eieren 10 st', match: 'exact', qty: 1, unit: '\u00D7' },
    { id: 'chicken', name: 'Chicken breast 1 kg', nl: 'Kipfilet', match: 'none', qty: 1, unit: '\u00D7' },
    { id: 'bread', name: 'Wholemeal bread', nl: 'Brood volkoren', match: 'exact', qty: 2, unit: '\u00D7' }
  ],
  stores: [
    { name: 'Dirk', matched: '17 of 18', distance: '1.9 km', total: 54.2, isVerdict: true },
    { name: 'Aldi', matched: '14 of 18', note: 'partly online', distance: '2.7 km', total: 51.1, partial: true },
    { name: 'Jumbo', matched: '18 of 18', distance: '1.1 km', total: 58.3, isUsual: true },
    { name: 'Albert Heijn', matched: '18 of 18', distance: '1.4 km', total: 61.05 },
    { name: 'Plus', matched: '16 of 18', distance: '4.5 km', total: 57.8, partial: true },
    { name: 'Lidl', noPrices: true }
  ],
  savedPerVerdict: [ { label: 'Oct 5', value: 6.8 }, { label: 'Oct 12', value: 5.3 }, { label: 'Oct 19', value: 7.2 }, { label: 'Oct 26', value: 4.1 } ],
  weeklyCheapest: [ { label: 'Oct 5', store: 'Dirk', saving: 3.9 }, { label: 'Oct 12', store: 'Dirk', saving: 2.6 }, { label: 'Oct 19', store: 'Jumbo' }, { label: 'Oct 26', store: 'Dirk', saving: 4.1 } ],
  pbMatches: [
    { chain: 'Jumbo', product: 'Calv\u00E9 pindakaas 350 g', tier: 'exact', price: 3.19, unit: '\u20AC 0.91 / 100 g' },
    { chain: 'Dirk', product: 'Calv\u00E9 pindakaas 350 g', tier: 'exact', price: 2.89, unit: '\u20AC 0.83 / 100 g' },
    { chain: 'Albert Heijn', product: 'Calv\u00E9 pindakaas 350 g', tier: 'exact', price: 3.29, unit: '\u20AC 0.94 / 100 g' },
    { chain: 'Aldi', product: 'store brand 350 g', tier: 'substitute', price: 1.99 },
    { chain: 'Plus', product: 'not found', tier: 'not found' }
  ]
};
window.LOONT_DATA = LOONT_DATA;
