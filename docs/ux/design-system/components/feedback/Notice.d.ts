import * as React from 'react';

/** Edge-state card inside a screen: no prices yet, prices out of date, too few to compare, offline. */
export interface NoticeProps {
  tone?: 'info' | 'stale' | 'offline' | 'danger';
  title?: React.ReactNode;
  children: React.ReactNode;
  actionLabel?: string;
  onAction?: () => void;
  icon?: string;
  style?: React.CSSProperties;
}

export declare function Notice(props: NoticeProps): JSX.Element;
