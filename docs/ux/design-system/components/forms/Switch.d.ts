import * as React from 'react';

/** iOS-style on/off switch (brand lock, settings toggles). */
export interface SwitchProps {
  checked?: boolean;
  onChange?: (v: boolean) => void;
  label?: string;
  disabled?: boolean;
  style?: React.CSSProperties;
}

export declare function Switch(props: SwitchProps): JSX.Element;
