import * as React from 'react';

/** Match-confidence dot for list items: full = exact everywhere, half = substitute somewhere, empty = not comparable. */
export interface MatchDotProps {
  match?: 'exact' | 'substitute' | 'none';
  size?: number;
  style?: React.CSSProperties;
}

export declare function MatchDot(props: MatchDotProps): JSX.Element;
