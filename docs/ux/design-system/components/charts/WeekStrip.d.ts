import * as React from 'react';

/** Tiles showing which store was cheapest for a list over recent weeks; for Insights. */
export interface WeekStripProps {
  weeks: Array<{ label: string; store: string; saving?: number }>;
  usual?: string;
  style?: React.CSSProperties;
}

export declare function WeekStrip(props: WeekStripProps): JSX.Element;
