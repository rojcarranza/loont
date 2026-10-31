import * as React from 'react';

/** Horizontal bars of the list total at every store, with the difference against the usual store; for Compare per store. */
export interface StoreBarsProps {
  stores: Array<{ name: string; total?: number; matched?: string; distance?: string; note?: string; partial?: boolean; isVerdict?: boolean; isUsual?: boolean; noPrices?: boolean }>;
  /** Name of the usual store; differences are shown against it */
  usual?: string;
  /** Euro value where bars start; defaults to a round number below the cheapest total. Always stated under the chart. */
  baseline?: number;
  style?: React.CSSProperties;
}

export declare function StoreBars(props: StoreBarsProps): JSX.Element;
