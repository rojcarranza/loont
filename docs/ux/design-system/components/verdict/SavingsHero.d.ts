import * as React from 'react';

/** Insights hero card: "Saved this month" and the big euro figure on leaf green. */
export interface SavingsHeroProps {
  label?: string;
  amount: number;
  caption?: React.ReactNode;
  style?: React.CSSProperties;
}

export declare function SavingsHero(props: SavingsHeroProps): JSX.Element;
