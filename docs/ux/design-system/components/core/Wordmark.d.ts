import * as React from 'react';

/** The Loont wordmark: lowercase "loont" in Bricolage Grotesque 800 with an apricot full stop. */
export interface WordmarkProps {
  /** Font size in px; the dot scales with it */
  size?: number;
  tone?: 'ink' | 'brand' | 'inverse';
  style?: React.CSSProperties;
}

export declare function Wordmark(props: WordmarkProps): JSX.Element;
