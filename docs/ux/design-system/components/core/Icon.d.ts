import * as React from 'react';

/** Renders one icon from the Loont icon set (Lucide line icons, 2px stroke, round caps). */
export interface IconProps {
  /** One of ICON_NAMES, e.g. "shopping-basket", "check", "map-pin" */
  name: string;
  size?: number;
  color?: string;
  strokeWidth?: number;
  /** If set the icon is announced; otherwise aria-hidden */
  label?: string;
  style?: React.CSSProperties;
}
export declare const ICON_NAMES: string[];

export declare function Icon(props: IconProps): JSX.Element;
