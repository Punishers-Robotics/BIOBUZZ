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

**Draft update, December 25, 2026 (reported):** The shooter is now described as
three versions. V1 and V2 used an adjustable hood; the planned V3 replaces it with
two topspin wheels over a fixed bottom and was **not yet built** as of December 25,
2026. All three sit on a lazy susan turret. See
[shooter versions V1-V3](#shooter-versions-v1-v3-moving-to-topspin).
The drivetrain is reported as V3, a bare motor driving each wheel through one gear
stage; see [drivetrain versions V1-V3](#drivetrain-versions-v1-v3-fewer-stages-between-motor-and-wheel).
The transfer is reported as V2, four overlapping rows of smaller rollers on a
straight ramp; see [transfer versions V1-V2](#transfer-versions-v1-v2-reducing-dead-spots).

**Draft update, December 29, 2026 (reported):** An intentional small dead spot
between intake and transfer, plus a servo stopper at the turret end, holds four
balls and keeps a fifth out; see [holding four balls](#holding-four-balls-intentional-dead-spot-and-servo-stopper).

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

**Clarification, December 20, 2026:** In chat, the user confirmed that the
counter-roller is smaller than the flywheel, which is why it spins faster
("one spins faster but is smaller"). Roller and flywheel diameters and the gear
ratio are still not recorded, so the surface-speed ratio remains uncalculated.

**Correction, December 25, 2026:** This section's "final design" label is
superseded. The user now describes the counter-roller as **V2** of three shooter
versions, followed by a planned V3; see
[shooter versions V1-V3](#shooter-versions-v1-v3-moving-to-topspin). The original
label is preserved above as the November 24 account.

### R2 master sketch

**Status:** Draft; pending human review  
**Source:** User-supplied chat brief and CAD graphic, December 29, 2026; no durable
source link.  
**Evidence status:** Reported. The graphic shows the layout's appearance only.  
**Graphic:** [R2 master sketch, side view](../assets/mechanical/master-sketch-r2.png)  
**Sketch date and student contributors:** Not yet recorded

The team used a master sketch for R2, the current whole-robot version. It is one
central 2D CAD layout that controls key dimensions, positions, and how parts
relate, and defines the basic shapes and most important features of all
assemblies. The user reports that it made CAD work more seamless and made it
easier for parts and assemblies to work together. No comparison was measured.

Colors: black is the drivetrain; light blue is the transfer rollers, pollen, and
outer size box; red and green are the transfer rail and side plate; purple is the
turret and shooter.

**Open questions:** Which subsystem versions the sketch shows; its dimensions.

### Drivetrain versions V1-V3: fewer stages between motor and wheel

**Status:** Draft; pending human review  
**Source:** User-supplied chat account and a three-step CAD graphic (V1, V2, V3
left to right, no text), December 25, 2026. No durable source link; the graphic
is not stored in this repository.  
**Evidence status:** Reported. The CAD graphic shows each design's appearance
only. No test logs, measurements, or efficiency data were inspected.  
**Version dates, student contributors, and V3 build status:** Not yet recorded

This expands the drivetrain row in the component table above, which recorded the
bevel-gear start and its replacement with a familiar earlier design. The user
labels these as drivetrain **V1-V3** (subsystem versions), distinct from whole-robot
iterations, which the user calls **R1, R2** (December 25, 2026).

| Version | Reported setup | Reported reason and result |
|---|---|---|
| V1: Bevel gears | Gearbox motor, then bevel gears, then a belt to the mecanum wheel | Tried for tight packaging. Tolerances were not good enough and there was too much grinding, so the team scrapped it. (Earlier record: "inconsistent.") |
| V2: Belt drive | 1150 RPM gearbox motor with a belt geared down 2:1 | Went back to the team's MTI design. Calculated wheel speed: 1150 / 2 = 575 RPM before losses. The gearbox and the belt both add friction, so efficiency is lost twice. The earlier record reports this replacement greatly improved driving. |
| V3: Bare motor (final) | Bare motor with no gearbox, driving the wheel gear to gear in one stage | Every gear or belt stage adds friction; since a reduction to the wheel is needed anyway, the team removed the gearbox. **Expected, not tested:** less friction and more torque at potentially the same wheel RPM. |

Main idea reported by the user: each version reduces the stages where power can
be lost (V1: gearbox + bevel gears + belt; V2: gearbox + belt; V3: one gear stage).

**Open questions:** V3 gear ratio, bare-motor free speed, and resulting wheel RPM;
whether V3 is built and running on the robot; any driving or efficiency test data.

### Intake: five wide with a planned side bias

**Status:** Draft; pending human review  
**Source:** User-supplied chat brief and CAD graphic, December 29, 2026; no durable
source link.  
**Evidence status:** Reported design and plans. This intake has **not been tested**;
the team is waiting on parts and expects testing to finish after the portfolio is due.  
**Graphic:** [Intake force diagram, top view](../assets/mechanical/intake-force-diagram.png)  
**Design date, version, and student contributors:** Not yet recorded

- **Width:** Five pollen wide, to drive into a group without lining up perfectly.
- **Rollers:** Gecko wheels in the middle pull pollen straight in (Fy). Mecanum
  wheels on both sides pull it in and push it toward the center (Fy and Fx).
- **Planned bias:** One side, tentatively the right, so pollen enters center first,
  then right, then left, instead of jamming.
- **Guides:** 3D printed guides behind the intake funnel pollen into the transfer.
  One side, tentatively the right, is planned to be steeper to add to the bias.
- **Limit of four:** The robot drives away from the fifth pollen so it does not control it.

**Planned testing:** Compare roller materials, which side to bias, and guide angle.
Record pollen collected per attempt, jams, and time to collect four. The user
reports hundreds of intake tests with different materials last year; no test
records were supplied.

**Open questions:** Final bias side and guide angles; last year's test records;
how the bias will be produced; how these guides relate to the earlier intake wedges.

### Transfer versions V1-V2: reducing dead spots

**Status:** Draft; pending human review  
**Source:** User-supplied chat account with five graphics, December 28, 2026:
a simplified dead-spot diagram (last season, V1, V2), transfer top view, left and
right side views, and a transfer-rail drawing marking a dead spot. No durable
source link; the graphics are not stored in this repository.  
**Evidence status:** Reported. The CAD views show appearance only. The user states
the dead-spot diagram is simplified, not to scale, covers only the straight
section, and that final measurements are still being checked.  
**Version dates, student contributors, and V2 build status:** Not yet recorded

**Definition (user):** a dead spot is anywhere no roller is touching the ball, so
it can stop moving.

| Version | Reported design | Reported problem or result |
|---|---|---|
| Last season's robot | Rollers that did not overlap | Many dead spots; the team used tape that needed constant maintenance. |
| V1 | Non-overlapping rollers; pollen held in a diamond pattern | Larger gaps between rollers; struggled to deliver fast, consistent throughput. |
| V2 | Straight-line ramp; smaller goBILDA gecko wheels in four overlapping rows; rollers compress the ball 2.57 mm; three counter-rollers at the back; two motors (one runs rows 1-3, the other runs row 4 and the three counter-rollers); holds only four balls to avoid over-collecting | Smaller, closer rollers give more contact points and act more like a conveyor belt. Early testing found **one** dead spot, where the rail changes from straight to curved. The user's wording for the outcome is "greatly reduced," not eliminated. |

**Gap equation (user-supplied):** L = 2 sqrt((R + r)^2 - (R + r - c)^2), where L is
the distance one roller stays in contact with the ball, R ball radius, r roller
radius, c = 2.57 mm compression, and s roller center-to-center spacing. If s > L,
there is a dead spot of length s - L; otherwise none. Assumes a flat rail and
round, rigid parts.

**Measurements added December 29, 2026 (reported in chat; no durable source link):**

| Measurement | Value |
|---|---|
| Transfer and intake wheel size | 48 mm, read as diameter, so r = 24 mm |
| Transfer roller center-to-center spacing (s) | 38 mm |
| Last intake wheel to first transfer wheel | About 53 mm, read as center to center (to confirm) |

The ball radius R is still not recorded, so L cannot be calculated yet. With
r = 24 mm and c = 2.57 mm, the equation gives no dead spot at 38 mm spacing only
if R is at least about 47.5 mm (a ball about 95 mm across). For a smaller ball it
predicts a gap, which would need checking against the observed behavior and the
equation's flat-rail, rigid-part assumptions.

**Estimate from supplied graphics, December 29, 2026 (not a measurement):** Scaling
the R2 master sketch and the to-scale intake view by the 48 mm wheels gives a
pollen diameter of about 70-73 mm. In the sketch, 38 mm matches the spacing between
consecutive transfer rollers, and about 53 mm matches the center-to-center spacing
of the first two rollers. With R = 36 mm, the equation gives L of about 35 mm, so
it predicts a small gap of about 3 mm at 38 mm spacing. Confirm R in CAD or with calipers.

#### Holding four balls: intentional dead spot and servo stopper

**Status:** Draft; pending human review  
**Source:** User-supplied chat account, December 29, 2026; no durable source link.  
**Evidence status:** Reported. No CAD, video, test data, or stopper code was
inspected. The repository's `TransferSubsystem` contains only a transfer motor.

- **Intentional dead spot:** The wider gap of about 53 mm between intake and
  transfer, compared with 38 mm within the transfer, leaves a small dead spot.
  The fourth ball sits there and blocks a fifth and sixth from entering.
- **Servo stopper:** A servo stopper at the turret end of the transfer, not at the
  dead spot, stops the balls at the position that best holds four: the fourth is
  not lost and a fifth is not picked up.
- **Tuning:** The team sets the stopper position through programming and
  experiment because real-life tolerances differ from the design. The user
  reports that this also makes it easier to fine-tune.

**Stopper drawing:** [Servo stopper CAD view](../assets/mechanical/servo-stopper.png),
supplied in chat December 29, 2026, with a request to include it in the portfolio.
Creator and design date are not recorded. The inspected drawing shows a flat arm,
wide and rounded at one end, with a large center hole and four smaller holes at
the narrow end. It does not show dimensions, material, or the stopper's mounted
position. Which edge touches the ball is not recorded.

**Clarification, December 29, 2026:** In follow-up chat, the user specified that
the dead spot is by the intake and the stopper is a separate location that "goes
to the turret," recorded here as the end where the transfer feeds the turret.
The first account said only that the stopper was "for the transfer."

**Open questions:** R (ball radius); whether 53 mm is center to center; whether
this intentional dead spot is separate from the straight-to-curved one found in
early testing; stopper servo position, code revision, and trial results; how the 2.57 mm compression was
determined; whether 38 mm is measured within one row or between consecutive
rollers across the overlapping rows (48 mm wheels cannot sit 38 mm apart in the
same row without colliding, which suggests the latter; offset rows touch the ball off-center, so
their effective compression may differ from 2.57 mm); the planned fix for the
straight-to-curved dead spot; how the earlier "triangle pattern" from the intake
wedges (component table above) relates to V1's diamond pattern; V2 build and
test dates.

### Flower intake: protecting the servo

**Status:** Draft; pending human review  
**Source:** User-supplied chat brief and CAD graphic, December 29, 2026; no durable
source link.  
**Evidence status:** Reported design intent. The graphic shows appearance and the
intended force path only. No impact test or load measurement was supplied.  
**Graphic:** [Flower intake load path](../assets/mechanical/flower-intake-load-path.png)  
**Design date, version, and student contributors:** Not yet recorded

- **Function:** Clears the four nectar out during autonomous. Rests loosely on the floor.
- **Drive:** A servo drives the arm through the black gear.
- **Problem:** A hit could go straight into the servo. A broken servo would stop
  the mechanism and could cost the match.
- **Solution:** A blue nub on the arm rests against the drivetrain, so the whole
  robot takes the impact.
- **Result:** Designed to reduce, not eliminate, the load on the servo.

In the graphic, the red arrow is a hit from the front and the green arrow is the
force going through the nub into the drivetrain, which is not shown.

**Open questions:** The final name (the user offered "flower intake" or "flower
injector"; this draft uses "flower intake"); whether this is the "flower emptier"
or "retractable wedge" recorded earlier; any match or impact observations.

### Shooter versions V1-V3: moving to topspin

**Status:** Draft; pending human review  
**Source:** User-supplied chat account, December 25, 2026, plus a CAD comparison
diagram ("From backspin to topspin") and an equation sheet ("The math behind our
spin") supplied in chat December 20-25, 2026. No durable source link; the
diagram and sheet are not stored in this repository.  
**Evidence status:** Reported. The CAD renders show the three designs'
appearance only. No trial counts, test logs, videos, or measurements were
inspected.  
**Version dates and student contributors:** Not yet recorded

| Version | Reported design | Reported reason and result |
|---|---|---|
| V1 | Flywheel with an adjustable hood and no counter-roller, reusing the shooter design from the team's MTI robot. The hood print/thickness iterations above appear to belong to this stage (inferred from their order before the counter-roller; not stated). | The team chose a design it expected to work. In testing, roughly **70% or more** of the first couple of balls fell back out after a shot; shots worked once more balls had piled up, which the user describes as not useful. Shots carried backspin. Trial count and test conditions are not recorded. |
| V2 | Added the shared-motor counter-roller (smaller, faster roller above the ball), still with the adjustable hood. | The fall-out rate was much lower, but too many balls still bounced out. The user reports that the counter-roller canceled backspin but did not give enough topspin, and that counter-rollers add more variability (a qualitative observation; no measurement). |
| V3 (planned) | A larger topspin wheel on top and a smaller wheel beneath, with a **fixed bottom** instead of an adjustable hood. | Intended to give the ball topspin, which the team found more useful for keeping balls in. **Not yet built** as of December 25, 2026; the expected improvement is based on the team's experience, not a test. |

**Turret and aiming (reported):** All three versions sit on a lazy susan that
turns the shooter to set the aiming angle, while the launcher sets launch
velocity. With V1 and V2's adjustable hood, more combinations of hood angle and
speed could reach the goal. With V3's fixed bottom, the shot relies entirely on
launch velocity. The user accepts the possible loss of versatility because it
simplifies aiming and the main goal is keeping balls in the goal.

**Planned calculations:** The user plans to calculate wheel surface speed, ball
spin, spin factor, and V3 wheel matching from the team's actual numbers. Wheel
diameters, wheel RPMs or gear ratios, and ball diameter are not yet recorded, so
no calculated values exist yet.

**Open questions:** What "fall out" refers to (the goal or the shooter), and how
the 70% estimate was observed; the MTI robot's season and event (see the open MTI
question in the [team record](../team/README.md)); V2's fall-out rate as a number;
V3 wheel sizes and build date.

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
with operating conditions. Building and testing the planned V3 shooter is reported
as upcoming; the date and test plan are not yet recorded. Preserve failed
approaches and what motivated each change rather than only documenting the final
component.
