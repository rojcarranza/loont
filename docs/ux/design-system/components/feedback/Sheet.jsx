import React from 'react';

// Bottom sheet (iOS .presentationDetents). Render inside a positioned screen container.
export function Sheet({ open = false, title, onClose, children, style }) {
  return (
    <div aria-hidden={!open} style={{ position: 'absolute', inset: 0, zIndex: 40, pointerEvents: open ? 'auto' : 'none' }}>
      <div onClick={onClose} style={{ position: 'absolute', inset: 0, background: 'rgba(29,42,36,.35)', opacity: open ? 1 : 0, transition: 'opacity var(--dur-base)' }}></div>
      <div role="dialog" aria-label={title} style={Object.assign({ position: 'absolute', left: 0, right: 0, bottom: 0, background: 'var(--bg-app)', borderRadius: '28px 28px 0 0', boxShadow: 'var(--shadow-sheet)', padding: '10px 20px 34px', transform: open ? 'none' : 'translateY(105%)', transition: 'transform var(--dur-slow) var(--ease-standard)', display: 'flex', flexDirection: 'column', gap: 16 }, style)}>
        <span style={{ alignSelf: 'center', width: 40, height: 5, borderRadius: 3, background: 'var(--cream-300)' }}></span>
        {title ? <h3 style={{ margin: 0, font: 'var(--type-title)', color: 'var(--text-strong)' }}>{title}</h3> : null}
        {children}
      </div>
    </div>
  );
}
