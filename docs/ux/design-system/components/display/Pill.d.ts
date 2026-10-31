import * as React from 'react';

/** Small rounded label: verdict pills on list rows, status tags (stale, substitute, brand locked), saving chips. */
export interface PillProps {
  children: React.ReactNode;
  /** yes = filled green ("Worth it: Dirk"); no = ink outline ("Not worth it"); saving = apricot; stale = amber; danger; info; brand; neutral; outline */
  tone?: 'yes' | 'no' | 'neutral' | 'outline' | 'saving' | 'stale' | 'danger' | 'info' | 'brand';
  size?: 'sm' | 'md';
  icon?: string;
  style?: React.CSSProperties;
}

export declare function Pill(props: PillProps): JSX.Element;
