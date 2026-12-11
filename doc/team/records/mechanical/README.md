# Mechanical: current robot details

Use this area for mechanisms, CAD, materials, wiring, hardware integration,
design decisions, and physical tests. Put code and control behavior in
[programming](../programming/README.md) and link related records.

This page describes the **current design**. Add dated design and test notes
beside it using the [activity-record guide](../../templates/activity-record.md).
See the [student guide](../../README.md) for naming and review instructions.

**Student owners:** Not yet recorded  
**Last reviewed:** Not yet recorded

## Current design and goals

The team's [game strategy](../strategy/game-strategy.md#biobuzz-priorities)
prioritizes hive tips, especially in autonomous, while largely setting aside
flowers except for autonomous emptying. This is the reported strategic context
for the design, not evidence of achieved match performance.

The reported first-MVP goal was pollen intake and shooting, selected through the
[September 26 strategy/design matrix](../strategy/2026-09-26-first-mvp-design-matrix.md).
The [iteration plan and execution summary](../strategy/README.md#iterative-design-plan-and-reported-execution)
now records the user's November 23, 2026 report that all listed V1 MVP requirements
are completed. This is draft reported status; actual performance has not been
independently verified.

## Mechanism and hardware details

The reported V1 includes a retractable flower-emptying wedge, pollen-only SWYFT
wheel intake, transfer and kicker, pollen-only shooter, and a turret with adjustable
hood. See the [canonical V1 requirements table](../strategy/README.md#v1-mvp-requirements-and-status)
for component details and the unresolved "molded silicon" material description.

The user reports the robot is currently built using wood, with a transition to
metal planned after additional testing. Wood plates are identified in the
component-iteration report below; a full material inventory, dimensions, CAD,
specific metal, and construction tradeoffs have not yet been recorded.

Additional component details and reported changes are captured below, including
the powered counter-roller, drivetrain replacement, and belt-spacing adjustments.

## System-design approach and component iterations

**Status:** Draft; pending human review  
**Source:** User-supplied description in chat November 23, 2026; no durable source
link supplied.  
**Evidence status:** Reported design work and qualitative observations; no CAD,
test logs, measurements, or videos were inspected for the original claims.
The November 24 photos below add visual evidence of four printed hood parts and
the assembled counter-roller design, not independent verification of backspin behavior.  
**Iteration dates and student contributors:** Not yet recorded

The team reports following system-design principles: discuss the desired outcome,
break it into smaller components, and aim to test and iterate component by
component toward the desired overall design. The examples below describe work
reported as performed after choosing the approach. They do not establish that
every component has completed validation.

| Component | Reported iterations or change | Purpose and reported result |
|---|---|---|
| Intake wedges | Printed approximately 5-7 different pairs | Mechanically guide balls into a desired triangle pattern for consistent transfer. Quantified transfer consistency has not been supplied. |
| Turret hoods and counter-roller | Printed 5+ hoods, adjusting thickness and angles to reduce backspin; ultimately selected a powered counter-roller | The user reports that the counter-roller removed backspin completely and spins twice as fast as the flywheel. Measurement methods and operating conditions have not been supplied. |
| Drivetrain | Started with bevel gears; replaced that design with a more familiar drivetrain used previously | The original drivetrain was reported as inconsistent; the replacement reportedly greatly improved driving performance. The source does not identify a specific failure mode or numerical comparison. |
| Belts and plate spacing | Adjusted belt distances after the first wood plates were cut because the belts were too loose | The user reports that everything ran more smoothly after the adjustments. Exact spacing changes, tension checks, and affected mechanisms have not been supplied. |
| Flower emptier | Printed 5+ versions, varying thickness and angle | Intended to maximize efficient emptying and intake. Specific timing, success rates, and the final geometry have not been supplied. |

Version counts remain approximate as reported. Intake-wedge counts refer to
**pairs**, not individual pieces. Keep the intake wedges and flower emptier
iterations distinct; the source does not identify them as the same component.

The counter-roller speed relationship is reported as twice the flywheel speed.
The November 24 follow-up below clarifies that the counter-roller is geared from
the same motor as the flywheel. The earlier account did not identify that drive
arrangement. Gear tooth counts, roller diameter, rotation direction, and speed
measurement details remain unknown; do not infer surface-speed ratios or a
validated zero-backspin result under all conditions.

These updates establish that wood plates were used in the prototype, but do not
identify every part made from wood. The described changes are not yet assigned
to specific Ri3D/V1 dates. In particular, they do not resolve which flower-emptying
version appeared in the [reported Ri3D video mention](2026-09-12-robot-in-three-days.md#supporting-evidence-and-follow-up).

### Hood iterations: print direction and thickness

**Status:** Draft; pending human review  
**Source:** User-supplied photo and explanation in chat November 24, 2026.
Original attachment:
`07caddd0-74d4-40c7-bc0d-6aef2154d942-ea76c576-98bf-4f19-9c35-57606fd6c88f-clipboard.jpg`.
No durable chat link supplied.  
**Photo:** [Four hood iterations, left to right](../assets/mechanical/hood-iterations.jpg)  
**Photo/iteration dates and creator:** Not yet recorded; the filename omits an
activity date rather than using the intake date as the photograph date.  
**Publication permission:** The user explicitly approved this image for the
portfolio on November 24, 2026. Permission is separate from factual review.

The inspected photo shows four blue printed hood parts arranged left to right.
The user identifies them as four of the hood iterations, not the complete set of
5+ hoods previously reported:

| Photo position (not a version number) | Reported change and observation |
|---|---|
| Far left | Printed standing upright, leaving horizontal filament layers that reportedly increased backspin. |
| Second from left | Printed lying down to achieve vertical filament layers; the team observed a slight reduction in backspin, but not elimination. |
| Third and fourth | Subsequently iterated thickness; no thickness measurements or direction of change supplied. |

The user reports that all four still resulted in backspin, prompting a different
approach. This supplements the earlier hood/counter-roller history; it does not
replace the 5+ total or identify dated version numbers. The causal explanation
about filament layers and the backspin outcomes are team reports, not established
by the still photograph. Test conditions and measurements remain unknown.
The selected publishing copy is `portfolio/assets/hood-iterations.jpg`.

**Clarification, November 24, 2026:** In follow-up chat, the user specified the
upright-to-lying-down print orientation change and clarified that the vertical
layers slightly reduced backspin: "Not perfect, but better." The earlier summary
only recorded the intended reduction, not this reported partial improvement.
All four still produced backspin, so the partial improvement does not contradict
the decision to use a different approach. These are print orientations, not a
claim that the photographed parts are positioned as they were during printing.

### Final hood design: shared-motor counter-roller

**Status:** Draft; pending human review  
**Source:** User-supplied photo `Hood counter roller.jpg` and explanation in chat
November 24, 2026; attachment identifier
`9b5331b8-d8a8-4316-900b-7f9cb1e3df8d-Hood counter roller.jpg`.
No durable chat link supplied.  
**Photo:** [Final hood and counter-roller assembly](../assets/mechanical/hood-counter-roller.jpg)  
**Photo/design dates, creator, and student contributors:** Not yet recorded  
**Publication permission:** The user explicitly requested this photo appear in
the portfolio with the hood iterations on November 24, 2026.

The user identifies this as the final design after the hood alternatives and
reports that the counter-roller eliminates all backspin. Their explanation is
that it spins twice as fast as the flywheel, negating backspin, and is geared
from the same motor that drives the flywheel. This clarifies the drive arrangement
without supplying gear tooth counts or a measured speed/backspin test.

The inspected photo shows the assembled blue hood, a small textured roller,
gears, and the larger wheel below. It supports the assembly's appearance, not its
operating speeds or the causal explanation. Backspin elimination remains the
team's reported observation; conditions, trial counts, rotational-speed units,
and measurements are not supplied. Do not equate the stated twice-speed
relationship with a measured surface-speed ratio.
The full publishing copy is `portfolio/assets/hood-counter-roller.jpg`.
The filename omits an unknown photo date rather than assigning the intake date.

## Tests, decisions, and evidence

Draft reported milestone: [September 12-14 Ri3D completion and submission](2026-09-12-robot-in-three-days.md).
The reported robot moved and shot balls into the hive to achieve tips.
The [iteration plan](../strategy/README.md#iterative-design-plan-and-reported-execution)
identifies Ri3D as the steel-thread stage preceding V1. The component summary
above adds reported design changes, but their stage-by-stage chronology and
performance measurements remain unrecorded. The historical Ri3D milestone does
not establish the current configuration or reliability.

## Next work and open questions

Additional testing before moving from wood to metal is planned. Test methods,
acceptance thresholds, results, transition timing, and owners are not yet recorded.
Useful supporting evidence includes version comparisons, CAD or photos,
before/after transfer and driving tests, and counter-roller/backspin observations
with operating conditions. Preserve failed approaches and what motivated each
change rather than only documenting the final component.
