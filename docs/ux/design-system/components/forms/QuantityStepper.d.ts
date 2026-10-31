import * as React from 'react';

/** Quantity control with large − and + buttons; minus becomes a bin at the minimum. */
export interface QuantityStepperProps {
  value?: number;
  /** "×" for pieces, or "kg", "g", "L" */
  unit?: string;
  /** Shown before the value, e.g. "€" so it reads "€ 3" */
  prefix?: string;
  min?: number;
  max?: number;
  step?: number;
  onChange?: (v: number) => void;
  style?: React.CSSProperties;
}

export declare function QuantityStepper(props: QuantityStepperProps): JSX.Element;
