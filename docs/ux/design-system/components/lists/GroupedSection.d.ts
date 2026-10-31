import * as React from 'react';

/** iOS inset-grouped container: header, white rounded card with hairline dividers, footer. */
export interface GroupedSectionProps {
  header?: React.ReactNode;
  footer?: React.ReactNode;
  children?: React.ReactNode;
  inset?: number;
  style?: React.CSSProperties;
}

export declare function GroupedSection(props: GroupedSectionProps): JSX.Element;
