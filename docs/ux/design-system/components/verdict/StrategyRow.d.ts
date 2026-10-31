import * as React from 'react';

/** One strategy line under a verdict (everything at X, usual store, best split) with total and extra km. */
export interface StrategyRowProps {
  label: React.ReactNode;
  total: number;
  extra?: string;
  tag?: string;
  recommended?: boolean;
  style?: React.CSSProperties;
}

export declare function StrategyRow(props: StrategyRowProps): JSX.Element;
