Horizontal bars of the list total at every store, with the difference against the usual store; for Compare per store.

```jsx
<StoreBars usual="Jumbo" stores={[{ name: 'Dirk', total: 54.2, matched: '17 of 18', distance: '1.9 km', isVerdict: true }, { name: 'Jumbo', total: 58.3, isUsual: true }, { name: 'Lidl', noPrices: true }]} />
```

Verdict store = leaf, usual = ink, others = pale leaf. Partial totals are hatched and carry *. A store with no prices shows an empty dashed track.
