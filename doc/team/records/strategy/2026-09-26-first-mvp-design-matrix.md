# First MVP scope: pollen intake and shooting

**Decision date:** September 26, 2026  
**Student authors/contributors:** Not yet recorded  
**Primary area:** Strategy; related mechanical design decision  
**Status:** Draft  
**Related current-details page:** [Strategy overview](README.md)

## Source and evidence status

The user supplied a design-matrix screenshot in chat on November 23, 2026,
stating that the team used it to decide to focus only on intaking and shooting
pollen for its first MVP. In follow-up, the user identified the decision date as
September 26; the year follows the 2026-2027 season context.

Attachment identifier:
`dafa9dbb-8a4a-4842-967a-f5f6cfa99735-d12a6214-22c3-4c86-aaae-92f4a63171a2-clipboard.png`.
No durable source link or original spreadsheet was supplied. The screenshot was
inspected and its arithmetic checked. The ratings' basis and the robot's actual
performance have not been independently verified. The image is not copied into
the repository.

## Purpose and alternatives

The team compared three design options to select its first MVP scope:

- Pollen
- Pollen + Nectar
- Dual-Launcher

These are the option names shown in the matrix. The detailed configuration of
each option, including what "Dual-Launcher" entails, has not yet been recorded.

## Decision matrix

Each weighted entry is the criterion weight multiplied by that option's score.
The criterion called "Weight" refers to a design consideration; it is distinct
from the numerical weighting assigned to every criterion.

| Criterion | Criterion weight | Pollen score | Pollen weighted | Pollen + Nectar score | Pollen + Nectar weighted | Dual-Launcher score | Dual-Launcher weighted |
|---|---|---|---|---|---|---|---|
| Reliability | 20 | 9 | 180 | 8 | 160 | 9 | 180 |
| Serviceability | 18 | 8 | 144 | 8 | 144 | 6 | 108 |
| Simplicity | 15 | 10 | 150 | 8 | 120 | 8 | 120 |
| Performance | 15 | 8 | 120 | 9 | 135 | 10 | 150 |
| MVP Readiness | 15 | 10 | 150 | 9 | 135 | 8 | 120 |
| Weight | 10 | 10 | 100 | 9 | 90 | 6 | 60 |
| Manufacturability | 5 | 9 | 45 | 8 | 40 | 8 | 40 |
| Cost | 2 | 9 | 18 | 9 | 18 | 8 | 16 |
| Total | 100 | | 907 | | 842 | | 794 |

All displayed products and totals agree with the transcribed scores and weights.
The scale, score definitions, how weights were chosen, and supporting estimates
or tests have not yet been supplied. These are decision-making ratings, not
measured reliability percentages, match scores, physical weights, or costs.

## Result and tradeoffs

The user reports that the team selected **only pollen intake and shooting for
the first MVP**. Pollen has the highest weighted total, 907, compared with 842
for Pollen + Nectar and 794 for Dual-Launcher.

The matrix rates Pollen lower on performance than both alternatives but higher
on simplicity and MVP readiness. Reliability and serviceability carry the largest
criterion weights, at 20 and 18. This documents the tradeoff represented in the
matrix; additional discussion or rationale beyond the scores has not been supplied.

This decision establishes the reported first-MVP scope, not completion of that
MVP, validation of its performance, or a permanent decision to exclude nectar
from later designs. A subsequent November 23, 2026 intake added the
[iteration plan and reported V1 completion](README.md#iterative-design-plan-and-reported-execution),
identifying Ri3D as the preceding steel-thread stage. That later report supplements
this decision record; it does not supply validation of the matrix ratings or the
specific mechanism changes between stages.

**Later strategy update, December 20, 2026:** The user reported a separate
current game-strategy decision to focus 100% on pollen scoring, informed by
external match-analysis research. Collection from flowers remains allowed,
but nectar and flower scoring are excluded. See the
[current strategy clarification](game-strategy.md#current-biobuzz-priorities-december-20-update).
This does not change the September matrix, its ratings, or its original MVP scope.

## Open questions and follow-up

Useful follow-up is to record the participating students and their contributions,
the option configurations, rating/weight rationale, and later tests or lessons
that supported or changed this decision. These details are not required to
preserve the matrix, but would make the engineering reasoning more understandable.

**Review:** Pending human review. Arithmetic checked; decision and rating basis
remain reported.
