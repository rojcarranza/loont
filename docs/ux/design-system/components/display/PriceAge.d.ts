import * as React from 'react';

/** Shows how old the prices are ("Prices today 06:10"), or an amber Stale tag. */
export interface PriceAgeProps {
  time?: string;
  label?: string;
  day?: string;
  stale?: boolean;
  staleText?: string;
  style?: React.CSSProperties;
}

export declare function PriceAge(props: PriceAgeProps): JSX.Element;
