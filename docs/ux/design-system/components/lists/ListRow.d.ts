import * as React from 'react';

/** Tappable row with optional icon tile, title, subtitle, value and chevron; the workhorse of every list. */
export interface ListRowProps {
  title: React.ReactNode;
  subtitle?: React.ReactNode;
  /** Icon name (rendered in a tinted tile) or any node, e.g. <MatchDot/> */
  leading?: string | React.ReactNode;
  leadingTone?: 'brand' | 'neutral' | 'saving';
  value?: React.ReactNode;
  trailing?: React.ReactNode;
  accessory?: 'chevron' | 'none';
  onClick?: () => void;
  destructive?: boolean;
  disabled?: boolean;
  style?: React.CSSProperties;
}

export declare function ListRow(props: ListRowProps): JSX.Element;
