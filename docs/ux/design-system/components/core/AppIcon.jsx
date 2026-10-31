import React from 'react';

// App icon: leaf green squircle with a lowercase "l" and the apricot full stop.
export function AppIcon({ size = 64, style }) {
  return (
    <span role="img" aria-label="Loont app icon" style={Object.assign({ width: size, height: size, borderRadius: size * 0.225, background: 'var(--leaf-600)', display: 'inline-flex', alignItems: 'center', justifyContent: 'center', boxShadow: 'inset 0 -' + size * 0.04 + 'px 0 rgba(0,0,0,.12)' }, style)}>
      <span style={{ display: 'inline-flex', alignItems: 'baseline', font: '800 ' + size * 0.7 + 'px/1 var(--font-display)', color: '#FFFFFF', letterSpacing: '-0.04em', marginTop: -size * 0.06, fontVariationSettings: '"opsz" 96' }}>
        l<span style={{ display: 'inline-block', width: size * 0.15, height: size * 0.15, borderRadius: '50%', background: 'var(--apricot-500)', marginLeft: size * 0.04 }}></span>
      </span>
    </span>
  );
}
