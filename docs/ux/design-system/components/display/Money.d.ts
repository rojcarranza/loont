import * as React from 'react';

/** Euro amount in Loont format ("€ 4.10"), tabular figures; also exports formatEuro(). */
export interface MoneyProps {
  amount: number;
  /** xl 40px display, lg 28px display, md 18px, sm 16px */
  size?: 'xl' | 'lg' | 'md' | 'sm';
  tone?: 'strong' | 'brand' | 'saving' | 'muted';
  prefix?: React.ReactNode;
  /** Appends * for partial totals */
  partial?: boolean;
  style?: React.CSSProperties;
}
export declare function formatEuro(amount: number): string;

export declare function Money(props: MoneyProps): JSX.Element;
