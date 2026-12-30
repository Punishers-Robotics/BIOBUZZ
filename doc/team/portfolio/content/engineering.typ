// ENG-01: records/strategy/engineering-process.md; strategy/README.md iteration plan.
// THINK-1A context: manual 6.3.2, Table 6-3; DES-2/5 context: 6.3.8, Table 6-9.
// Process and test prompts are explanatory, not completed validation.
// Stage scopes are reported; V2 completion and quantitative gains are not claimed.

#import "../template.typ": evidence-card, story-flow

#let engineering-process = [
  == Design the whole robot, then its parts
  System design connects our game strategy to systems, subsystems, and modules.
  The V-model pairs each design level with its matching test.

  #align(center,
    image(
      "/assets/system-design-v-model.png",
      width: 5.5in,
      alt: "Supplied V-model: requirements, system, subsystem, and module design descend to the build phase; acceptance, system, integration, and unit tests connect matching design and test levels.",
    ),
  )

  == Prove the cycle before adding features
  #story-flow(
    evidence-card("Steel Thread")[
      Prove the complete cycle: drive, collect pollen, move, and shoot.
    ],
    evidence-card("MVP")[
      Make that cycle reliable enough for matches and meaningful driver practice.
    ],
    evidence-card("Incremental value")[
      Add measurable value to one capability without breaking existing behavior.
    ],
  )

  == Let game strategy guide each version
  #text(size: 10pt)[
    #table(
      columns: (0.8fr, 2.3fr),
      inset: 6pt,
      table.header([Robot stage], [Our focus]),
      [*Ri3D: Steel Thread*], [Start with pollen intake and hive shooting; Ri3D moved and shot to tip hives.],
      [*V1: MVP*], [Pollen intake, transfer, shooter, and turret/hood; TeleOp and autonomous across alliances and starts.],
      [*V2: focused upgrades*], [Target pollen-only hive tips in auto/TeleOp and partner-adaptable autonomous.],
    )
  ]

  *Our upgrade rule:* test the change, recheck the complete scoring cycle,
  and compare it with the original goal before building on it.
]
