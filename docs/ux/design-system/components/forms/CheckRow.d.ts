import * as React from 'react';

/** In-store checklist item with a big round tick; works offline in the aisle. */
export interface CheckRowProps {
  label: React.ReactNode;
  detail?: React.ReactNode;
  checked?: boolean;
  onChange?: (v: boolean) => void;
  style?: React.CSSProperties;
}

export declare function CheckRow(props: CheckRowProps): JSX.Element;
