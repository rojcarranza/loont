import * as React from 'react';

/** Bar showing the saving against the user’s own “Worth it from” threshold; sits under the verdict box. */
export interface ThresholdMeterProps {
  saving: number;
  threshold?: number;
  store?: string;
  style?: React.CSSProperties;
}

export declare function ThresholdMeter(props: ThresholdMeterProps): JSX.Element;
