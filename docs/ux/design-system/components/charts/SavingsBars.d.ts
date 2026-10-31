import * as React from 'react';

/** Vertical bars of saved euros, e.g. per followed verdict this month; for Insights. */
export interface SavingsBarsProps {
  data: Array<{ label: string; value: number }>;
  /** Tallest bar in px */
  height?: number;
  style?: React.CSSProperties;
}

export declare function SavingsBars(props: SavingsBarsProps): JSX.Element;
