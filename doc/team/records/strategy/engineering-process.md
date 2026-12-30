# Engineering process: system design and incremental capability

**Status:** Draft; pending human review  
**Source:** User-supplied process overview and V-model screenshot in chat
December 21, 2026; no durable source link supplied.  
**Process adoption date and student contributors:** Not yet recorded  
**Related current-details page:** [Strategy overview](README.md)

## Purpose and source boundaries

The user requested an engineering-process portfolio page immediately after
"Finding our MVP (pollen)," connecting system design, Steel Thread and MVP,
and a robot iteration plan driven by game strategy.

The supplied screenshot, attachment
`6fd52f18-2606-4c4b-951f-85a2a8fb4bf0-clipboard.png`, was inspected. It depicts
a V-model linking requirements, system, subsystem, and module design to
acceptance, system, integration, and unit testing, with a build phase at the
bottom. The original diagram's author, source, and reuse rights were not
supplied. The initial portfolio draft used a locally authored explanatory
diagram rather than reproducing the screenshot.

**Image selection and title correction, December 21, 2026:** The user explicitly
requested the supplied picture instead of the recreated diagram and the title
"Our Engineering Process." The selected
[V-model crop](../assets/strategy/system-design-v-model.png) preserves the
diagram's original pixels, labels, and colors, removing only the surrounding
dark background and notes. The crop is 948 by 681 pixels from rectangle
x=20, y=54, width=948, height=681 in the 1476 by 2044 screenshot. The original
attachment remains unchanged; the raw surrounding notes are not copied.
The publishing copy is byte-identical to this record asset. The user's request
selects the image for portfolio use; it does not identify the original creator,
creation date, or independently establish third-party reuse rights.

The overview describes the team's intended engineering approach, not evidence
that every design/test stage was completed. Its lift, endgame, house analogy,
and numbered upgrade examples are generic explanations, not reports of
mechanisms built or a Version 1-5 history for this team. It does not establish
competition reliability, inspection acceptance, or measured improvements.

## System design and matching tests

System design starts with how the entire robot will achieve game objectives,
before designing individual parts. Decompose the goal into major systems,
their subsystems, and individual modules; plan how to check the design at each
level. The V-model pairs each level with a corresponding test:

| Design level | Intended work | Matching test |
|---|---|---|
| Requirements analysis | Identify scoring and endgame goals, size limits, and FTC rule constraints. | Acceptance testing: check the complete robot against the original goals and applicable inspection requirements. |
| System design | Identify how drivetrain, intake, scoring, software, and other needed systems combine to achieve the game strategy. | System testing: run the complete robot through scoring cycles, autonomous routines, and driver practice. |
| Subsystem design | Decide how mechanisms, sensors, and control functions work together within each system. | Integration testing: check interfaces and coordinated behavior, such as intake feeding the transfer and shooter. |
| Module design | Select and design parts such as motors, gearing, bearings, brackets, and printed components. | Unit testing: check individual components and functions, such as a spinning intake or responding sensor. |

The build phase connects design to testing: manufacture parts, assemble
mechanisms, wire electronics, and write software. The model describes a
design-to-test relationship, not a requirement to defer all testing until
the whole robot is built. The supplied incremental approach repeats this
reasoning as the robot changes.

## Steel Thread, MVP, and incremental value

- **Steel Thread:** the simplest end-to-end scoring cycle: drive, collect a game
  piece, move to a scoring location, and score. Temporary materials or basic
  mechanisms can establish that the main systems work together.
- **Minimum Viable Product (MVP):** improve the core cycle's reliability until
  the simplest robot can play matches, score consistently, withstand competition
  conditions, and support useful driver practice. These are intended readiness
  goals, not newly verified results.
- **Incremental value:** improve one capability at a time after the MVP.
  Each change should add measurable value without breaking existing behavior.
  Recheck the affected components, interfaces, complete cycle, and original goals.

The supplied lesson is to prioritize working capabilities over accumulating
features. Vision, driver assistance, and indicators should support the core
capability rather than distract from proving and stabilizing it. The source's
judgmental comparison of teams is not adopted as team-facing or portfolio wording.

## Connection to the team's robot iteration plan

The existing [iteration plan and reported execution](README.md#iterative-design-plan-and-reported-execution)
provides the team-specific connection:

| Stage | Recorded focus and boundary |
|---|---|
| Ri3D / Steel Thread | Simplest pollen intake and hive-shooting cycle. The [Ri3D record](../mechanical/2026-09-12-robot-in-three-days.md) reports movement and shooting to achieve hive tips; it does not verify every listed plan requirement. |
| V1 / MVP | Pollen intake, transfer, and shooter; turret/hood; TeleOp and autonomous across alliance/start configurations. The user previously reported all listed V1 requirements completed, not measured match reliability. |
| V2 / incremental value | The [current game strategy](game-strategy.md#reveal-day-question-v1-options-and-v2-focus) focuses 100% on pollen scoring and maximizing hive tips in auto and TeleOp. [Modular autonomous](game-strategy.md#adaptable-autonomous-routines) supports adaptation to partners' needs. V2 completion is not reported. |

This is a stage/scope connection, not a newly supplied chronological test log.
It preserves the September first-MVP choice separately from the later
season-long pollen-only commitment. Existing uncertainty about flower-emptying
timing in the Ri3D record remains unresolved.

The [component-iteration history](../mechanical/README.md#system-design-approach-and-component-iterations)
records examples of changes and qualitative observations. Their dates, stage
assignments, measurements, and complete validation remain unrecorded.

## Strategy-led subsystem iteration: December 23 clarification

**Source:** User account while revising the judging speech December 23, 2026;
no durable chat link supplied. This addition is draft/reported, pending human
review.

The user described a clear game strategy as the starting point for defining
the MVP. The goal was to avoid both overbuilding and underbuilding, keeping
design effort focused on the capabilities the team wanted to perform well.
The robot was broken into components designed around that overall MVP.

The user reported frequently testing subsystems in isolation to find what
worked and improve the designs. The goal was to bring those iterated subsystems
together and test them as a cohesive robot; the account does not independently
establish completion of integrated testing or measured whole-robot reliability.

The early hood was supplied as an example: multiple iterations ultimately led
to a counter-roller that reportedly eliminated backspin. This is consistent
with the existing [hood and counter-roller history](../mechanical/README.md#hood-iterations-print-direction-and-thickness),
not a new dated test or a universal performance guarantee. Dates, test conditions,
trial counts, and quantitative measurements were not supplied.

For the speech, the user requested explaining this concrete process rather
than discussing the V-model without showing it. This changes the speech
approach, not the previously selected diagram or the portfolio page.

## Strategy-led MVP and subsystem examples: December 26 clarification

**Source:** User-supplied speech feedback in chat December 26, 2026; no durable
chat link supplied. Draft/reported; pending human review.

The user clarified that, based on the game strategy, the engineering process
begins by defining the minimum viable product. Subsystems are designed around
that MVP, tested in isolation, and then brought together as one robot.

The [updated mechanical account](../mechanical/README.md#updated-transfer-and-three-turret-iterations)
provides the examples: diamond-pattern transfer to straight-line ramp, and
three full turret iterations progressing from two bottom shooters to a top
shooter. It preserves counter-roller observations and distinguishes the
topspin theory from measured results.

The stated integration lesson is that one weak subsystem affects the whole
robot. The user reports that the robot now meets its MVP by consistently
shooting all four balls into the goal. No test conditions, shot counts, or
measured accuracy were supplied; this remains a reported capability rather
than independent acceptance-test verification.

The earlier hood example remains factual history above, but is removed from
slide seven's spoken script. The transfer/turret examples belong on slide eight
instead. This speech revision does not change the portfolio or its diagram.

## Open evidence and review

Process adoption date, student contributions, quantitative acceptance thresholds,
test records at each V-model level, and the basis for accepting each upgrade
remain useful follow-up. No new tests, competition outcomes, formal portfolio
review, or award assessment were performed in this intake.

**Review:** Pending human review. Process descriptions, prior completion reports,
and independently checked evidence remain separate.
