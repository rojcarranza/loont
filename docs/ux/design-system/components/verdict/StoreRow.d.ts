import * as React from 'react';

/** Compare-per-store row: chain name, matched count, distance, total; verdict/usual tags; partial and no-price states. */
export interface StoreRowProps {
  name: string;
  matched?: string;
  distance?: string;
  total?: number;
  partial?: boolean;
  isVerdict?: boolean;
  isUsual?: boolean;
  noPrices?: boolean;
  note?: string;
  onClick?: () => void;
  style?: React.CSSProperties;
}

export declare function StoreRow(props: StoreRowProps): JSX.Element;
