import * as React from 'react';

/** Bottom tab bar with the three Loont tabs: Insights, Groceries, Settings. */
export interface TabBarProps {
  tabs?: Array<{ id: string; label: string; icon: string }>;
  value?: string;
  onChange?: (id: string) => void;
  style?: React.CSSProperties;
}

export declare function TabBar(props: TabBarProps): JSX.Element;
