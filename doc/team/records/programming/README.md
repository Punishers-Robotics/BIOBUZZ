# Programming: current code and control details

Use this area for autonomous behavior, TeleOp controls, sensors, algorithms,
configuration, tuning, and programming tests. Link physical mechanism details from
[mechanical](../mechanical/README.md) instead of duplicating them.

This page describes the **current implementation**. Add dated implementation
and test notes beside it using the [activity-record guide](../../templates/activity-record.md).
See the [student guide](../../README.md) for naming and review instructions.

**Student owners:** Not yet recorded  
**Last reviewed:** Not yet recorded

## Current behavior and goals

The [game-strategy record](../strategy/game-strategy.md#biobuzz-priorities)
identifies autonomous hive tips, autonomous flower emptying, and leave/park as
priorities. Exact routes, target counts, and reliability measurements have not
yet been supplied.

In follow-up to the iteration-plan image supplied November 23, 2026, the user
reported all V1 MVP requirements completed. The
[canonical plan and status](../strategy/README.md#v1-mvp-requirements-and-status)
includes TeleOp, autonomous operation alone/with an alliance and across different
colors/start locations, Limelight AprilTag/hive-position identification, and
field-ball sensing. This is draft reported capability, not independently verified
code behavior or reliability. The field-ball sensing implementation is unspecified.

## Implementation and setup

**Draft; evidence checked December 18, 2026:** The inspected
[PedroPathingConstants](../../../../TeamCode/src/main/java/org/firstinspires/ftc/teamcode/Common/PedroPathingConstants.java)
builds a Pedro Pathing follower with a Pinpoint localizer, odometry-pod
configuration, and inch distance units.
[FollowerSubsystem](../../../../TeamCode/src/main/java/org/firstinspires/ftc/teamcode/Subsystems/FollowerSubsystem.java)
updates that follower and reads its estimated position and heading. Team
targeting calculations combine that estimate with goal coordinates to compute
distance and robot-relative aiming direction. Pedro Pathing and Pinpoint are
external software/hardware components, not team-authored localization.

The user described this combination with known goal locations during the
December 18 page revision. Use "estimated position and heading," not a claim
that localization is perfect or always correct. The goal pose in this checkout
is explicitly an example, and no localization accuracy, drift, or successful
actuator integration was established. See the [aiming drafting basis](#stationary-shot-calibration-and-aiming-drafting-basis)
for the code and illustration boundaries.

## Commands, subsystems, and season-to-season reuse

**Status:** Draft; pending human review  
**Source:** User account while adding a software slide to the judging speech
December 23, 2026; no durable chat link supplied  
**Evidence status:** Reported reuse and programming goals; ported revisions and
comparative tests not supplied

The user reports that organization into commands and subsystems made it easy
to port much of last season's code to this season's robot with minor
adjustments. The stated benefit is building on the prior season's success
rather than starting over.

**Speech clarification, December 26, 2026 (draft/reported):** The user replaced
the broad "industry-standard practices" label with concrete definitions:
commands describe things the robot needs to do; subsystems represent the
hardware controlled to carry out those commands. The speech no longer limits
minor adjustments to new tuning values. The December 23 account used those
broader/tuning-specific descriptions; neither account is an independent
architecture audit or a measurement of porting effort.

The primary programming goal for this year is to make autonomous routines
easily adjustable to the needs of alliance partners. This reinforces the
existing [modular autonomous strategy](../strategy/game-strategy.md#adaptable-autonomous-routines),
not a newly verified result for every partner or routine.

**AI-use clarification, December 24, 2026:** The user reports using AI to
help move prior-season code forward and adjust it for new subsystems.
See the [team AI workflow](../team/ai-assisted-workflow.md) for tools,
student content ownership, documentation reuse, and the professional-skills
goal. This supplements the earlier tuning-only description without claiming
specific completed integrations or verified code behavior.

**Autonomous recipe clarification, December 23, 2026:** While refining the
judging Q&A, the user reported building autonomous around known field positions,
with automatic adjustment for alliance color and starting position. The team
plans numerous pre-coded options for different alliance partnerships and an
adjustable final parking location to align with other robots. The intended
selection approach is to fill in an autonomous "recipe" suited to the alliance.
The partner options, parking adjustment, and recipe selection remain plans,
not newly confirmed completed features. No selection-interface details,
specific challenge overcome, code revision, or comparative tests were supplied.
Draft/reported; pending human review. No durable chat link supplied.

Specific ported modules, code revisions, tuning values, porting effort, and
current-season reliability measurements were not supplied or checked.
The general reuse report does not identify whether particular features such
as the readiness light have been integrated, or establish a current calibrated
shooting model. Preserve the feature-specific evidence boundaries below;
industry-standard practices are user-reported, not an independent code audit.

## Flexible autonomous recipes

**Status:** Draft; pending human review  
**Source:** User account and third-software-page request in chat
December 24, 2026; no durable chat link supplied  
**Evidence status:** Reported named-position approach and planned configuration;
no new code revision, setup-interface evidence, or reliability tests supplied

The team wants BIOBUZZ autonomous to work like a recipe it can fill in after
learning about its alliance. The proposed routine choices are **solo**,
**alliance**, and **leave & park only**. Within each routine, the goal is to
select alliance color, starting position, and final park position during
pre-run setup **without changing code**.

This refines the December 23 recipe account above. It specifies the routine
families and configuration fields, not a newly demonstrated completed setup
interface or proof that all combinations work. The account does not specify
buttons, menus, coordinates, default values, or exact route sequences.

The user also identified a need for easy adjustments to ball pickup locations
when an alliance partner does not have an autonomous routine that loads balls.
This is a separate adaptability requirement. The no-code setup goal explicitly
covers color, start, and final park; the user did not establish that pickup
locations are already selectable without code changes.

The user reports that autonomous code is based on **named field positions**
that are easy to understand, making it readable and adjustable for alliance
partnerships. Actual identifiers and coordinates were not supplied with this
account. Do not invent code examples or present conceptual labels as exact
repository identifiers.

The purpose is to adapt the team's contribution to its partner's capabilities,
not to claim measured score gains, automatic partner detection, or autonomous
reliability. This supplements the
[alliance strategy](../strategy/game-strategy.md#adaptable-autonomous-routines).

**Speech clarification, December 26, 2026 (draft/reported):** The user describes
varying the start position, end position, and actions in the middle, like a
recipe filled in and adjusted as the team learns about its alliance partner.
This is a reported flexibility account and explanatory metaphor. It does not
independently establish that every combination works, specify a fourth
no-code selector for intermediate actions, or replace the earlier setup/test
boundaries. No new code revision or reliability evidence was supplied.

## Driver-assistance story: reported behavior and plans

**Status:** Draft; pending human review  
**Source:** User discussion in chat December 18, 2026; no durable source link supplied

The user selected making driving easier as a programming portfolio story,
combining auto-aiming turret behavior, flywheel adjustment, and a
ready-to-shoot light. The reported purpose of the turret is to reduce the need
for precise chassis positioning in front of the goals.

The user reports that a readiness light was used last season and plans to bring
the same code forward. Include it in story planning as a planned carry-forward,
not a verified current-season integration. The readiness conditions, light
states, sensor inputs, and current-season results have not been supplied.

**Driver-assistance clarification, December 23, 2026:** While refining the
judging Q&A, the user explained that the control light tells the driver when
the robot has four pollen and is ready to shoot; otherwise, it is difficult
to tell whether all pollen are present. The expected benefit is faster cycle
time and maximizing each shot series with a full robot. The user also reports
that auto-aiming and flywheel adjustments allow shooting from multiple field
locations. These are reported functions and intended benefits, not measured
cycle-time gains, a guaranteed shooting range, or new confirmation of
current-season light integration. Sensor inputs and the precise readiness
logic were not supplied. Draft; pending human review. No durable chat link supplied.

**Flywheel clarification, December 18, 2026:** The user explained that the
flywheel automatically adjusts speed for distance to the goal. The intended
driver benefit is freedom to travel across the field and find an open shot at
different distances rather than return to one precise shooting position.
This clarifies the control objective and distance input, not a measured operating
range, guaranteed scoring from every position, or verified integration.
At this point the distance source, model, speed units, and control method were
unspecified. The later [aiming and calibration clarification](#stationary-shot-calibration-and-aiming-drafting-basis)
identifies the localization/goal-coordinate approach and distinguishes
last-season calibration from reuse of its method; it does not establish a
current fitted model or speed-control implementation.

**Light-copy direction, December 18, 2026:** The user asked for present-tense
portfolio copy because the light is expected shortly and they do not want
future editing work. This is editorial direction, not confirmation of completed
installation. Preserve the reported prior-season use and planned carry-forward
here. Reader-facing copy describes the light's function without rollout
language or an unsupported assertion of completed current-season integration.

In the same discussion, the user reports using the same code for TeleOp and
autonomous and for both alliances. The user further clarified that the exact
same code handles Red/Blue, different starting locations, and autonomous
routines, auto-adjusting to driver needs. The reported architectural benefit is
maintaining one centralized implementation whose changes benefit all
combinations of alliance, starting position, and autonomous routine.
Specific adaptation mechanisms, supported combinations, and the actual robot
code revision remain unverified. This supports the selected driver-assistance
story, not a separately selected architecture page or demonstrated reliability
improvement.

The checkout inspected during story discussion has targeting calculations in
`FollowerSubsystem`, but these alone do not establish actuator integration or
successful automatic aiming. Its `FlyWheelSubsystem` uses fixed motor power,
and `LimelightSubsystem` is a placeholder. These observations limit what that
checkout establishes; they do not disprove behavior on another robot revision.
No robot demonstration, comparative driver trials, or current-season reliability
results were supplied or checked.

## Stationary-shot calibration and aiming: drafting basis

**Status:** Draft; pending human review  
**Source:** User planning discussion and explicit drafting choice in chat
December 18, 2026; no durable source link supplied

The user selected a second software page about repeated stationary test shots
to determine the flywheel-velocity equation, and calculating distance and angle
to the goal. Shooting while moving is excluded from this page and reserved for
a mention among tuning enhancements on the last software page.

When asked about the calibration evidence, the user chose: "Draft the method
and aiming geometry now, without a measured-results graph or fitted
coefficients." This authorizes a method-level explanation, not a claim that
current-season trials, curve comparisons, or validation shots were completed.
At that drafting stage, no new shot counts, measurements, selected equation,
units, fit errors, or current-season performance results were supplied.

**Subsequent clarification, December 18, 2026:** The user asked to explain the
actual shooting-to-Desmos process rather than generic proposed calibration
steps. They reported shooting hundreds of balls from different field
locations, waiting for a velocity to work consistently at a distance before
recording the distance/velocity pair, then entering sufficient pairs into
Desmos, an online graphing tool, to derive the associated equation for code.
No numerical definition of consistency, exact shot count, actual data rows,
distance/speed units, or fit/validation errors was supplied.

Because the historical portfolio also described hundreds of shots and Desmos,
the agent explicitly asked which robot the completed testing applied to. The
user answered: **"Last season's robot; we are reusing the approach."** This
supersedes the generic method-only narrative with a reported historical
process and current reuse of that approach, not completed current-season
calibration or proof that last season's coefficients apply to this robot.
The exact testing dates and code revision remain unrecorded; do not assign
the chat date as the testing date. Preserve the earlier [historical model](prior-portfolio-software-ideas.md#flywheel-velocity-model)
as a separate reference. No new graph, coefficients, model comparison,
validation shots, or measured current-season improvement is established.

For the geometry, the inspected `FollowerSubsystem.getDistanceToGoal()` uses
coordinate differences and `Math.hypot`; `getAngleToGoal()` uses
`Math.atan2(dy, dx)`, subtracts robot heading after converting to degrees, applies
driver adjustments, and normalizes to -180 through 180 degrees. The page
simplifies this to stationary geometry, omitting driver offsets and motion
prediction rather than claiming to reproduce every control step.
`FieldPose.centerOfGoal()` is explicitly a working example whose season poses
still need definition. Its coordinates are not verified BIOBUZZ goal locations.
The page therefore uses a labeled illustrative geometry schematic, not an
official BIOBUZZ field drawing, actual coordinates, or measured shot data.

## Tests, decisions, and evidence

Not yet recorded. Link repeatability tests, tuning results, telemetry, failure
cases, and decisions. State known limitations.

Related draft records: [Ri3D robot milestone](../mechanical/2026-09-12-robot-in-three-days.md)
and [Field Awareness presentation on odometry and Pedro Pathing](../outreach/stem-awareness/2026-10-17-field-awareness-presentation.md).
Neither entry identifies tested code revisions or verifies the current robot's
programming behavior; the presentation is recorded as knowledge sharing.

## Next work and open questions

The team reports additional robot testing before a planned wood-to-metal change.
Programming-specific test coverage, acceptance conditions, code revisions,
results, and owners have not yet been supplied.

## Historical references and ideas

The [prior-portfolio software ideas](prior-portfolio-software-ideas.md) capture
three pages supplied December 17, 2026: software principles, `MatchState`/`MyRobot`
patterns, and goal-targeting/shooting mathematics. This draft preserves ideas and
historical reported claims to draw from later, not verified current BIOBUZZ
behavior. The exact source season and code revision are not yet recorded.
The driver-assistance story above was selected December 18, 2026. Other
historical ideas and their visualization remain undecided; no historical
implementation or result is promoted to current-season evidence by that choice.
