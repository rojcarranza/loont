import * as React from 'react';

/** Round icon-only button for nav bars and toolbars (Share, Add, More); always pass a label. */
export interface IconButtonProps {
  icon: string;
  /** Accessible label, required (VoiceOver) */
  label: string;
  tone?: 'plain' | 'filled' | 'tonal' | 'neutral';
  /** Diameter in px; default 48 (never below 44) */
  size?: number;
  iconSize?: number;
  disabled?: boolean;
  onClick?: () => void;
  style?: React.CSSProperties;
}

export declare function IconButton(props: IconButtonProps): JSX.Element;
