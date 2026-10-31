import React from 'react';

const LABELS = { exact: 'Exact match at every store', substitute: 'Substitute at one or more stores', none: 'Not comparable' };

// Full = exact match everywhere, half = substitute somewhere, empty = not comparable.
export function MatchDot({ match = 'exact', size = 14, style }) {
  const c = 'var(--text-strong)';
  const bg = match === 'exact' ? c : match === 'substitute' ? 'linear-gradient(90deg,' + c + ' 50%, transparent 50%)' : 'transparent';
  return <span role="img" aria-label={LABELS[match]} title={LABELS[match]} style={Object.assign({ display: 'inline-block', width: size, height: size, borderRadius: '50%', border: '2px solid ' + c, background: bg, flexShrink: 0 }, style)}></span>;
}
