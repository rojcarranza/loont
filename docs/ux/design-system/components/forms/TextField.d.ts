import * as React from 'react';

/** Labelled single-line input (home address, threshold). */
export interface TextFieldProps {
  label?: string;
  value?: string;
  placeholder?: string;
  hint?: string;
  type?: string;
  onChange?: (v: string) => void;
  style?: React.CSSProperties;
}

export declare function TextField(props: TextFieldProps): JSX.Element;
