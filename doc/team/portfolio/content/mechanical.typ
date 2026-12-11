// Story MECH-01. Think: manual 6.3.2, Table 6-3, THINK-1A/B/C/D.
// Sources: records/strategy/game-strategy.md; records/strategy/README.md;
// records/strategy/2026-09-26-first-mvp-design-matrix.md;
// records/mechanical/README.md#system-design-approach-and-component-iterations.
// Photo and explanation: records/mechanical/README.md#hood-iterations-print-direction-and-thickness.
// Final design: records/mechanical/README.md#final-hood-design-shared-motor-counter-roller.
// Paths above are relative to doc/team. Outcomes remain team-reported.

#import "../template.typ": brand, evidence-card, comparison, story-flow

#let options = (
  (label: "Pollen (selected)", total: 907),
  (label: "Pollen + Nectar", total: 842),
  (label: "Dual-Launcher", total: 794),
)

#let choices = [
  == Let strategy set the scope
  We prioritize hive tips, especially in autonomous, and want to make it easier
  for an alliance partner to contribute. Our September 26, 2026 matrix compared
  three options for the first MVP, not the robot's permanent season scope.

  #story-flow(
    evidence-card("Goal")[Hive tips; alliance-friendly contribution.],
    evidence-card("Compare")[Three options against eight weighted criteria.],
    evidence-card("Choose")[Pollen-only intake and shooting for the first MVP.],
  )

  == Compare the options, not just the totals
  #{
    let largest = calc.max(..options.map(option => option.total))
    for (index, option) in options.enumerate() {
      if index > 0 { v(7pt) }
      grid(
        columns: (125pt, 1fr, 34pt),
        gutter: 9pt,
        align: horizon,
        text(weight: if index == 0 { "bold" } else { "regular" })[#option.label],
        block(width: 100%, height: 15pt, fill: brand.pale, radius: 3pt)[
          #block(
            width: option.total / largest * 100%,
            height: 15pt,
            fill: if index == 0 { brand.accent } else { brand.highlight },
            radius: 3pt,
          )
        ],
        align(right, text(weight: "bold")[#option.total]),
      )
    }
  }
  #v(5pt)
  #text(size: 10pt)[
    Our weighted decision totals; bars start at zero. These are our planning ratings,
    not measured robot performance or match scores.
  ]

  #v(6pt)
  #comparison[
    === What carried weight?
    #table(
      columns: (1fr, auto),
      inset: 4pt,
      table.header([Criterion], [Weight]),
      [Reliability], [20],
      [Serviceability], [18],
      [Simplicity], [15],
      [Performance], [15],
      [MVP readiness], [15],
      [Weight], [10],
      [Manufacturability], [5],
      [Cost], [2],
    )
    #text(size: 10pt)[Total = sum of weight x rating; weights total 100.]
  ][
    === The tradeoff we accepted
    *Simplicity:* We rated Pollen 10, versus 8 for both alternatives.

    *MVP readiness:* We rated Pollen 10, versus 9 for Pollen + Nectar and 8 for
    Dual-Launcher.

    *Performance:* We rated Pollen 8, below the alternatives' 9 and 10.

    We gave reliability and serviceability the largest weights. Our matrix favors
    the simpler first scope; we still need tests to establish reliability.
  ]

  #v(6pt)
  #text(weight: "bold", fill: brand.accent)[Next: improve the components within that scope.]
  #linebreak()
  #text(size: 10pt)[
    Our review draft: we still need to document rating definitions and supporting
    estimates. Prepared with GitHub Copilot assistance.
  ]
]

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
      gutter: 18pt,
      align: horizon,
      image(
        "/assets/hood-counter-roller.jpg",
        width: 1.7in,
        height: 2.27in,
        fit: "contain",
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
          This is our qualitative observation; we have not yet recorded
          measured results or test conditions.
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
      Our goal was consistent transfer; we still need to quantify consistency.
    ],
    evidence-card("Replace an inconsistent design")[
      *Bevel gears to a familiar drivetrain.*

      We replaced our inconsistent drivetrain with a prior design we knew.
      We observed greatly improved driving, without a recorded numerical comparison.
    ],
    evidence-card("Correct loose belts")[
      *Adjust distances after cutting wood plates.*

      Our belts were too loose, so we changed their spacing.
      We observed smoother operation; exact spacing and tension checks still
      need to be documented.
    ],
    evidence-card("Refine flower emptying")[
      *5+ flower-emptier versions.*

      We varied thickness and angle to improve emptying and intake.
      These were separate from our intake wedges; timing and success rates
      still need to be recorded.
    ],
  )

  == Carry the learning into the next build
  We adjusted geometry when fit or ball flow needed attention. When our drivetrain
  was inconsistent, we replaced the approach rather than continuing to refine it.
  Our shooter followed a similar pattern: changing print orientation helped, but
  persistent backspin led us to a powered counter-roller.

  == Validate before moving to metal
  We have completed our V1 capabilities in wood and plan more testing before
  moving to metal. Completion is not yet a measured reliability result.

  #evidence-card("Our next documentation priorities")[
    Add dated before/after tests and their operating conditions; record student
    contributions; add intake photos and the dimensions behind our changes.
    These are next steps, not completed tests or assigned responsibilities.
  ]
  #v(6pt)
  #text(size: 10pt)[
    Our counts are approximate and our observations qualitative.
    We still need iteration dates, quantitative results, and test conditions.
    Prepared with GitHub Copilot assistance.
  ]
]
