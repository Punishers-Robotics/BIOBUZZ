# Prior-portfolio software ideas: principles, patterns, and goal targeting

**Source period:** Described by the user as last year's portfolio; exact season and implementation dates not supplied  
**Intake date:** December 17, 2026  
**Student authors/contributors:** Not identified in the supplied pages  
**Primary area/category:** Programming / Historical reference and ideas  
**Status:** Draft  
**Related current-details page:** [Programming overview](README.md)

## Source and evidence status

The user supplied three portfolio-page screenshots in chat and requested that
their software ideas be captured for later use, without selecting a visualization
for the new portfolio:

| Source page | Visible title | Supplied attachment |
|---|---|---|
| 9 | Software principles | `57818179-2c6b-4c13-bd2b-6a8cd55e8e9e-clipboard.png` |
| 10 | Software patterns | `ff267d3d-730f-4b1f-bb33-6b06330e5e0e-clipboard.png` |
| 11 | Finding the goal! | `1f0e84ae-3c8a-462c-b08e-7414d9e98e8b-clipboard.png` |

The screenshots were inspected for their text, code examples, diagrams, and
graphs. They establish what the prior portfolio presented, not that the
implementation or reported outcomes were independently verified. No durable
source link, original portfolio PDF, tested code revision, raw shot data, or
timing records were supplied. Raw screenshots are not copied into the repository.

These are historical ideas and reported claims, **not a description of the
current BIOBUZZ implementation**. Do not transfer prior-season field coordinates,
shooting models, performance claims, or code behavior into current records or
publishing copy without confirming applicability. No activity date is inferred
from the intake date, and no portfolio page allocation or visual treatment is
selected here.

## Software principles

The prior page's main thought was making code easy to understand, maintain, and
test. It attributed easier maintenance across robot iterations, few changes or
bugs, and potential reuse in future seasons or by other teams to intentional
software design. Those benefits were reported without quantified change counts,
defect records, or evidence of adoption by other teams.

| Principle | Reasoning captured from the prior page |
|---|---|
| Don't Repeat Yourself (DRY) | Write logic once and reuse it consistently, reducing the places students must maintain and supporting testability. |
| Single responsibility | Give a class or method one responsibility and one reason to change. |
| Encapsulation and cohesion | Hide hardware and other implementation details behind usable interfaces; keep related concepts together. |
| Clean code | Use meaningful class, method, and variable names, with small classes and methods that are easier to understand. |

The page explained these ideas through a layered architecture:

| Layer | Reported role and relationship |
|---|---|
| Hardware | Map motors, servos, and sensors once within their owning subsystem. The page described this as avoiding competing access to the same hardware; no concurrency or race-condition analysis was supplied. |
| Subsystems | Represent robot components such as intake, transfer, outtake, and follower, encapsulating hardware details so other code can use a consistent interface. |
| Commands | Implement actions such as shooting, combining related subsystems for individual or coordinated tasks. |
| OpModes | Schedule commands through triggers, timers, or an explicit sequence. The page reported sharing the same commands between TeleOp and autonomous rather than duplicating action logic. |

The diagram showed OpModes using Commands, Commands using Subsystems, and
Subsystems using Hardware. This is a captured explanation of the prior design,
not a verified dependency map of the current repository.

## Software patterns

The prior page highlighted `MatchState` and `MyRobot` as foundational patterns
for writing OpModes and adjusting behavior across robot designs. It reported
implementation time improving from hours to minutes. A chart compared
"Our patterns" with "Typical FTC code" for a typical OpMode, but supplied no
timing method, trial count, comparable task definition, or substantiated
external baseline. Preserve the qualitative historical claim; do not treat
the chart as measured current-season performance.

### MatchState and field poses

`MatchState` centralized match configuration through a singleton accessible
throughout the code. The example initialized it through gamepad input:

- D-pad left/right releases selected Blue/Red alliance.
- D-pad up/down releases selected `NearGoal`/`FarFromGoal` autonomous start position.
- The selected start position was used to initialize the starting pose.

A `FieldPose.getPoseForAlliance` example obtained the alliance from `MatchState`
and called `pose.mirror()` for Red. The idea to draw from is centralizing match
configuration and field-location transformations rather than repeating
alliance-specific coordinates throughout the code. The coordinate frame,
mirroring convention, and current-season applicability were not supplied.

### MyRobot and shared robot state

The page described `MyRobot` as extending `Robot` and providing access to
subsystems and shared state from OpModes, Commands, and Subsystems. Its diagram
listed `mode`, `useFixedTurret`, `isTransferFull`, and `isShooting`, together with
driver-aim adjustment, telemetry, hardware-map, and gamepad access.

Reported examples included:

- Changing `isTransferFull` when the transfer was full so the transfer subsystem
  could stop itself.
- Allowing driver turret-aim adjustments to compensate for odometry drift.
- Passing controllable robot state to downstream systems to exercise behavioral
  variations in automated tests.

No test cases, results, state-transition specification, or code revision were
provided. The screenshots do not establish which behavior belonged to
team-written code versus a library, or that a singleton/shared-state approach
is the selected design for the current season.

## Goal targeting and shooting calculations

The prior page described continuously determining distance and angle from the
robot to a goal, including predicting robot position for a shot while moving.
`FieldPose` centralized field locations to improve readability.

### Distance and predicted position

The displayed `centerOfGoal()` example returned an alliance-adjusted
`Pose(9, 134)`. These are historical example coordinates; units and coordinate
conventions were not specified.

The distance example obtained `getPredictedPoseForShot()`, subtracted its x/y
coordinates from the goal coordinates, and returned
`Math.hypot(dxPrediction, dyPrediction)`. The page connected that calculation
to the Pythagorean theorem.

A separate expression described future x position as `x + vx * t`.
The screenshot did not specify the prediction horizon, velocity source,
y-axis prediction, shot travel-time model, or tested accuracy. Do not infer
a complete moving-shot compensation implementation from that expression.

### Angle and turret heading

The code example computed:

```java
double fieldAngle = Math.atan2(dyPrediction, dxPrediction);
double turretTargetAngle = fieldAngle - predicted.getHeading();
return normalize(turretTargetAngle);
```

The idea is to compute the field-relative goal direction, account for the robot's
heading, and normalize the resulting turret target angle. The screenshot's
separate displayed angle formula used an arctangent of `dx / dy`, whereas the
code used `atan2(dy, dx)`. Preserve that discrepancy rather than silently treating
the two expressions as equivalent. Axis conventions, angle units, normalization
range, and the implementation of `normalize` were not supplied.

### Flywheel velocity model

The prior page reported collecting makes and misses across hundreds of shots at
different field distances, entering results into Desmos, comparing multiple
fits, and choosing a cubic regression as the best fit for the observed data.
It displayed the following model:

```text
y = 0.000156599 x^3 - 0.0145812 x^2 + 6.39732 x + 1139.12912
```

The graph showed sample points and a fitted curve. The underlying observations,
exact shot count, distance and velocity units, tested distance range, alternative
fits, fit error, validation trials, and measured accuracy improvement were not
supplied. "Optimal flywheel velocity" is the source page's description, not an
independently established optimum or a current-season tuning recommendation.
Do not reuse these coefficients on the current robot without new supporting data.

## Ideas to draw from later

The user has not chosen how to visualize these topics in the new portfolio.
Keep the following as source ideas, not selected stories or completed work:

| Idea | Evidence that would establish current applicability |
|---|---|
| Explain how software responsibilities fit together | Current classes, hardware ownership, dependencies, and an example command shared across operating modes. |
| Show why central match/robot state is useful | Current configuration and state transitions, student reasoning, and an example of behavior or testing affected by that state. |
| Connect software mathematics to a robot decision | Current coordinate conventions, actual targeting logic, measurements, and a documented decision supported by the calculations. |
| Explain tuning as an engineering process | Current shot data, alternatives compared, fit/validation results, and what students changed or learned. |

These evidence questions belong in records and internal planning, not as team
TODOs on reader-facing portfolio pages. Historical material may explain growth
when accurately labeled; it must not stand in for current-season accomplishments.
No new portfolio content, award assessment, robot-code change, or generated PDF
is authorized by this intake.

**Review:** Pending human review; historical implementation and outcome claims remain reported.
