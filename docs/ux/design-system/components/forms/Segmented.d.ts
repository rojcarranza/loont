import * as React from 'react';

/** Segmented control for 2–3 views ("Per store" / "Per item"). */
export interface SegmentedProps {
  options: Array<string | { value: string; label: string }>;
  value?: string;
  onChange?: (v: string) => void;
  style?: React.CSSProperties;
}

export declare function Segmented(props: SegmentedProps): JSX.Element;
