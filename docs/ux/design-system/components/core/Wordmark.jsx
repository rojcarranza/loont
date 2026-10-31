import React from 'react';

const INK = { ink: 'var(--ink-900)', brand: 'var(--leaf-700)', inverse: '#FFFFFF' };

// The Loont wordmark: lowercase "loont" set in Bricolage Grotesque 800, closed with an apricot full stop.
// The full stop is the brand idea: one answer, stated plainly.
export function Wordmark({ size = 32, tone = 'ink', style }) {
  return (
    <span aria-label="Loont" role="img" style={Object.assign({ display: 'inline-flex', alignItems: 'baseline', font: '800 ' + size + 'px/1 var(--font-display)', letterSpacing: '-0.035em', color: INK[tone] || INK.ink, fontVariationSettings: '"opsz" 96' }, style)}>
      loont<span style={{ display: 'inline-block', width: size * 0.2, height: size * 0.2, borderRadius: '50%', background: 'var(--apricot-500)', marginLeft: size * 0.05 }}></span>
    </span>
  );
}

