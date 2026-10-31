import * as React from 'react';

/** One plain-English finding from the user’s lists, with an apricot icon dot. */
export interface InsightRowProps {
  icon?: string;
  children: React.ReactNode;
  style?: React.CSSProperties;
}

export declare function InsightRow(props: InsightRowProps): JSX.Element;
