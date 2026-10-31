import * as React from 'react';

/** Single-choice row with a check circle, for set-up and pickers ("Where do you usually shop?"). */
export interface ChoiceRowProps {
  label: React.ReactNode;
  detail?: React.ReactNode;
  selected?: boolean;
  icon?: string;
  onSelect?: () => void;
  style?: React.CSSProperties;
}

export declare function ChoiceRow(props: ChoiceRowProps): JSX.Element;
