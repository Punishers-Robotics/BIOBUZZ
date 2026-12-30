// STRAT-01 / former MECH-01 MVP choice: consolidated December 20, 2026.
// Reveal-day concern, V1 options, and V2 focus are reported decision history.
// V2 completion is not claimed. Exodus is brief prior-season context.
// records/strategy/2026-09-26-first-mvp-design-matrix.md is the earlier MVP choice.
// Research: https://www.youtube.com/watch?v=qs1QseTQ1W4 (RoboCodex).
// Title/description checked; full video/transcript and dataset not inspected.
// DES-4/5 context: manual 6.3.8, Table 6-9; no whole-robot coverage claim.
// THINK-1C context: manual 6.3.2, Table 6-3; no measured strategy comparison.
// Detailed Auto Excellence routine is excluded by user direction.

#import "../template.typ": comparison

#let game-strategy = [
  At our very first meeting, on game-reveal day, we questioned whether flower
  scoring and nectar would really matter. We felt those tasks could distract us
  and limit our overall effectiveness.

  == Use a weighted matrix to find our MVP
  On September 26, 2026, we compared three options for our first minimum viable
  product (MVP). Reliability and serviceability carried the largest weights.

  #text(size: 10pt)[
    #table(
      columns: (1.6fr, 0.6fr, 0.8fr, 1fr, 1fr),
      align: (left, center, center, center, center),
      inset: 4pt,
      table.header([Criterion], [Weight], [Pollen], [Pollen + Nectar], [Dual-Launcher]),
      [Reliability], [20], [9], [8], [9],
      [Serviceability], [18], [8], [8], [6],
      [Simplicity], [15], [10], [8], [8],
      [Performance], [15], [8], [9], [10],
      [MVP readiness], [15], [10], [9], [8],
      [Weight], [10], [10], [9], [6],
      [Manufacturability], [5], [9], [8], [8],
      [Cost], [2], [9], [9], [8],
      [*Weighted total*], [*100*], [*907*], [*842*], [*794*],
    )
    #v(4pt)
    Ratings, not measured performance. Total = sum of criterion weight x rating.
  ]

  *We selected pollen-only intake and shooting for the first MVP.*
  We accepted a lower performance rating (8 versus 9 and 10) for higher
  simplicity and MVP readiness ratings (both 10).

  == Keep options open, then focus V2
  We built V1 with the option to enable nectar and flower scoring later.
  We have since changed our mind: *V2 focuses 100% on pollen scoring* and
  maximizing hive tips in *both autonomous and TeleOp*. RoboCodex's analysis
  of *8,000+ FTC matches* helped inform this later strategy decision.

  *Collection is different from scoring:* we may still collect pollen from
  flowers, but we are not pursuing flower or nectar scoring.

  == Match the plan to the phase
  #comparison[
    === Qualification: ranking points
    Prioritize ranking points: pursue wins and achievable challenges,
    avoid zero-ranking-point matches, and show our value as a partner.
  ][
    === Finals: outscore the opponent
    Outscore the opposing alliance. Ranking-point challenges still matter
    when they contribute to our score.
  ]

  *Stay focused:* agree on roles, avoid penalties and unreliable bonus
  distractions, and retain leave and park in our match plan.

  == Make our partner's job easier
  Exodus was last season's world champion at the FIRST Championships and
  also won MTI. We partnered with them at MTI and watched them to learn.
  Their partner-first approach informs our strategy:
  *modular software lets us easily adapt autonomous routines to our partner's needs*.

  #text(size: 10pt)[Prepared with GitHub Copilot assistance.]
]
