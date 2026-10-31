import * as React from 'react';

/** Product search box at the top of a list; optional barcode button. */
export interface SearchFieldProps {
  value?: string;
  placeholder?: string;
  onChange?: (v: string) => void;
  onScan?: () => void;
  style?: React.CSSProperties;
}

export declare function SearchField(props: SearchFieldProps): JSX.Element;
