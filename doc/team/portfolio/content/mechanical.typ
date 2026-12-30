// Story MECH-01. Think: manual 6.3.2, Table 6-3, THINK-1A/B/C/D.
// Sources: records/strategy/game-strategy.md; records/strategy/README.md;
// records/strategy/2026-09-26-first-mvp-design-matrix.md;
// records/mechanical/README.md#system-design-approach-and-component-iterations.
// Photo and explanation: records/mechanical/README.md#hood-iterations-print-direction-and-thickness.
// Final design: records/mechanical/README.md#final-hood-design-shared-motor-counter-roller.
// Paths above are relative to doc/team. Outcomes remain team-reported.

#import "../template.typ": brand, evidence-card

#let iterations = [
  == Change the print
  #text(size: 10pt)[Four of our 5+ hood iterations, shown in the order discussed below.]

  #image(
    "/assets/hood-iterations.jpg",
    width: 100%,
    height: 1.7in,
    fit: "cover",
    alt: "Four blue printed hood iterations arranged left to right.",
  )
  #v(4pt)
  // Match caption centers to the photographed parts, not equal page thirds.
  #pad(x: 7%)[
    #grid(
      columns: (1fr, 1fr, 2fr),
      column-gutter: 9pt,
      align: center,
      ..(
        (
          title: [Printed upright],
          body: [
            We printed our first hood standing up. Its horizontal layers
            increased backspin.
          ],
        ),
        (
          title: [Printed lying down],
          body: [
            We laid the next hood down to print vertical layers.
            Backspin decreased slightly.
          ],
        ),
        (
          title: [Then we changed thickness],
          body: [
            With the new print orientation, we tried different thicknesses
            in the next two hoods. Backspin persisted.
          ],
        ),
      ).map(step => [
        #line(length: 0pt, end: (0pt, 9pt), stroke: 1pt + brand.highlight)
        #v(4pt)
        #text(size: 10pt, weight: "bold", fill: brand.accent)[#step.title]
        #v(4pt)
        #text(size: 10pt)[#step.body]
      ]),
    )
  ]
  #v(10pt)
  #block(
    width: 100%,
    inset: (x: 12pt, y: 9pt),
    stroke: (left: 3pt + brand.highlight),
  )[
    *Less backspin was not enough.* All four hoods still produced backspin,
    so we moved from changing the printed surface to adding a powered roller.
  ]

  == Change the mechanism
  #block(width: 100%, fill: brand.pale, inset: 12pt, radius: 5pt)[
    #grid(
      columns: (1.7in, 1fr),
      gutter: 16pt,
      align: top,
      image(
        "/assets/hood-counter-roller.jpg",
        width: 1.7in,
        alt: "Final assembly: textured counter-roller above the blue hood, with gears beside it and the flywheel below.",
      ),
      [
        #text(size: 16pt, weight: "bold", fill: brand.accent)[One motor. Two speeds.]
        #v(7pt)
        We gear our counter-roller from the same motor as the flywheel.
        The roller spins *twice as fast* to counter the backspin.

        #text(weight: "bold", fill: brand.accent)[Our observed result: no backspin.]
        #v(5pt)
        #text(size: 10pt)[
          This is our qualitative observation, not a measured backspin result.
        ]
      ],
    )
  ]
]

#let system-iterations = [
  == Each change addressed a specific problem
  #grid(
    columns: (1fr, 1fr),
    gutter: 16pt,
    evidence-card("Guide the transfer")[
      *About 5-7 intake wedge pairs.*

      We printed different pairs to guide balls into a triangle pattern.
      Our goal was consistent transfer.
    ],
    evidence-card("Replace an inconsistent design")[
      *Bevel gears to a familiar drivetrain.*

      We replaced our inconsistent drivetrain with a prior design we knew.
      We observed greatly improved driving, without a recorded numerical comparison.
    ],
    evidence-card("Correct loose belts")[
      *Adjust distances after cutting wood plates.*

      Our belts were too loose, so we changed their spacing.
      We observed smoother operation.
    ],
    evidence-card("Refine flower emptying")[
      *5+ flower-emptier versions.*

      We varied thickness and angle to improve emptying and intake.
      These were separate from our intake wedges.
    ],
  )

  == Apply what we learned
  We adjusted geometry when fit or ball flow needed attention. When our drivetrain
  was inconsistent, we replaced the approach rather than continuing to refine it.
  Our shooter followed a similar pattern: changing print orientation helped, but
  persistent backspin led us to a powered counter-roller.

  == A wood-built V1
  We have completed our V1 capabilities in wood. This is a development milestone,
  not a measured reliability result.

  #v(6pt)
  #text(size: 10pt)[
    Our counts are approximate and our observations qualitative.
    Prepared with GitHub Copilot assistance.
  ]
]
