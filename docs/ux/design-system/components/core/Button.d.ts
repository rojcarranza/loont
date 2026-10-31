import * as React from 'react';

/**
 * Big, thumb-friendly action button; one primary per screen.
 * @startingPoint section="Actions" subtitle="Primary, secondary, tonal and plain buttons" viewport="700x340"
 */
export interface ButtonProps {
  children: React.ReactNode;
  /** primary = filled leaf green (one per screen); secondary = ink outline (the honest "no" path, e.g. "Buy at Jumbo"); tonal; plain = text link; danger */
  variant?: 'primary' | 'secondary' | 'tonal' | 'plain' | 'danger';
  /** lg 56px (screen CTA), md 48px, sm 36px pill */
  size?: 'lg' | 'md' | 'sm';
  block?: boolean;
  /** Icon name from the Loont icon set (Lucide) */
  icon?: string;
  trailingIcon?: string;
  disabled?: boolean;
  onClick?: () => void;
  type?: 'button' | 'submit';
  style?: React.CSSProperties;
}

export declare function Button(props: ButtonProps): JSX.Element;
