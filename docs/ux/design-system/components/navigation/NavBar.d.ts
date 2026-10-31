import * as React from 'react';

/** Top bar: large left-aligned title for tab roots, or inline back + title for pushed screens. */
export interface NavBarProps {
  title: React.ReactNode;
  variant?: 'large' | 'inline';
  backLabel?: string;
  onBack?: () => void;
  trailing?: React.ReactNode;
  subtitle?: React.ReactNode;
  style?: React.CSSProperties;
}

export declare function NavBar(props: NavBarProps): JSX.Element;
