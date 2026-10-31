import * as React from 'react';

/** Bottom sheet for short tasks (edit quantity, pick a store); render inside a relatively positioned screen. */
export interface SheetProps {
  open?: boolean;
  title?: React.ReactNode;
  onClose?: () => void;
  children?: React.ReactNode;
  style?: React.CSSProperties;
}

export declare function Sheet(props: SheetProps): JSX.Element;
