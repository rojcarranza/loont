import * as React from 'react';

/**
 * The verdict box: "Worth it." / "Not worth it." with the instruction and the saving; equal weight for yes and no.
 * @startingPoint section="Verdict" subtitle="Worth it / Not worth it verdict box" viewport="700x660"
 */
export interface VerdictCardProps {
  verdict?: 'yes' | 'no';
  /** Defaults to "Worth it." / "Not worth it." */
  title?: React.ReactNode;
  /** e.g. <>Go to <b>Dirk</b> (Ferdinand Bolstraat).</> */
  instruction?: React.ReactNode;
  /** e.g. "You save € 4.10 compared with Jumbo, your usual store. 1.9 km from you." */
  detail?: React.ReactNode;
  style?: React.CSSProperties;
}

export declare function VerdictCard(props: VerdictCardProps): JSX.Element;
