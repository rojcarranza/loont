import React from 'react';
import { Icon } from '../core/Icon.jsx';

const DEFAULT_TABS = [
  { id: 'insights', label: 'Insights', icon: 'chart-no-axes-column' },
  { id: 'groceries', label: 'Groceries', icon: 'shopping-basket' },
  { id: 'settings', label: 'Settings', icon: 'settings' }
];

// Three tabs: Insights (home), Groceries, Settings. Translucent cream with blur, fixed to the bottom.
export function TabBar({ tabs = DEFAULT_TABS, value = 'insights', onChange, style }) {
  return (
    <nav style={Object.assign({ display: 'flex', justifyContent: 'space-around', alignItems: 'flex-start', height: 'var(--tabbar-h)', paddingTop: 8, background: 'color-mix(in oklab, var(--bg-app) 82%, transparent)', backdropFilter: 'blur(20px) saturate(1.6)', WebkitBackdropFilter: 'blur(20px) saturate(1.6)', borderTop: '1px solid var(--border-hairline)' }, style)}>
      {tabs.map(t => {
        const on = t.id === value;
        return (
          <button key={t.id} type="button" aria-current={on ? 'page' : undefined} onClick={() => onChange && onChange(t.id)}
            style={{ flex: 1, display: 'flex', flexDirection: 'column', alignItems: 'center', gap: 3, minHeight: 50, border: 'none', background: 'transparent', cursor: 'pointer', color: on ? 'var(--brand)' : 'var(--text-faint)' }}>
            <span style={{ width: 56, height: 30, borderRadius: 15, display: 'flex', alignItems: 'center', justifyContent: 'center', background: on ? 'var(--brand-soft-strong)' : 'transparent', transition: 'background var(--dur-base)' }}><Icon name={t.icon} size={24} strokeWidth={on ? 2.5 : 2} /></span>
            <span style={{ font: (on ? '700' : '600') + ' var(--size-tab)/16px var(--font-text)' }}>{t.label}</span>
          </button>
        );
      })}
    </nav>
  );
}
