// PROG-01: records/programming/README.md#driver-assistance-story-reported-behavior-and-plans.
// Control: manual 6.3.7, Table 6-8; Think: 6.3.2, Table 6-3.
// Reported approach, not verified performance or criterion coverage.
// No readiness conditions, sensor wiring, or historical shot coefficients inferred.
#import "../template.typ": brand, story-flow, evidence-card

#let assistance-point(title, body) = [
  #text(size: 12pt, weight: "bold", fill: brand.accent)[#title]
  #v(5pt)
  #body
]

// PROG-02: records/programming/README.md#stationary-shot-calibration-and-aiming-drafting-basis.
// User clarified that completed hundreds-of-shots/Desmos work was last season;
// this season reuses the approach, not established coefficients or results.
// Geometry follows FollowerSubsystem's hypot/atan2/heading operations for a
// stationary illustration, not its motion prediction or driver adjustments.
#let stationary-shooting = [
  == Know our position. Calculate the shot.
  Pinpoint odometry tracks our movement, and Pedro Pathing provides our
  estimated position and heading. We compare that estimate with known goal
  coordinates: distance sets the flywheel-speed target, while direction and
  robot heading set the turret angle.

  #v(8pt)
  #grid(
    columns: (3.6in, 1fr),
    gutter: 16pt,
    align: top,
    [
      #layout(size => {
        let scale = size.width / 360
        block(width: 100%, height: 300 * scale)[
          #place(top + left)[
            #image("/assets/stationary-shot-geometry.svg", width: 100%,
              alt: "Illustrative stationary robot R and goal G, separated by horizontal dx and vertical dy. The diagonal is distance d. Robot heading and goal direction differ by the turret turn angle; this is not an official field layout.")
          ]
          #place(dx: 260 * scale, dy: 17 * scale)[
            #text(size: 11pt, weight: "bold", fill: brand.accent)[Goal G]
          ]
          #place(dx: 37 * scale, dy: 173 * scale)[
            #text(size: 11pt, weight: "bold", fill: brand.accent)[Robot R]
          ]
          #place(dx: 183 * scale, dy: 240 * scale)[#text(size: 11pt)[dx]]
          #place(dx: 313 * scale, dy: 140 * scale)[#text(size: 11pt)[dy]]
          #place(dx: 125 * scale, dy: 100 * scale)[
            #text(size: 11pt, fill: brand.accent)[Distance d]
          ]
          #place(dx: 165 * scale, dy: 192 * scale)[#text(size: 10pt)[Heading]]
          #place(dx: 117 * scale, dy: 170 * scale)[#text(size: 10pt)[Turn]]
          #place(dx: 74 * scale, dy: 267 * scale)[#text(size: 10pt)[x]]
          #place(dx: 20 * scale, dy: 215 * scale)[#text(size: 10pt)[y]]
        ]
      })
      #v(6pt)
      #align(center, text(size: 10pt)[
        Our stationary-shot geometry schematic.
        Positions are illustrative, not an official BIOBUZZ field layout.
      ])
    ],
    [
      #assistance-point("How far is the goal?")[
        Our coordinate differences give the horizontal and vertical separation
        between robot R and goal G.
      ]
      $ "dx" = x_g - x_r quad "dy" = y_g - y_r $
      $ d = sqrt("dx"^2 + "dy"^2) $

      #assistance-point("Which way should we aim?")[
        We use both coordinate differences to find the goal's direction
        in the field coordinate frame.
      ]
      $ theta_g = op("atan2")("dy", "dx") $

      The turret needs a direction relative to our robot, not just the field.
      We subtract our robot heading and wrap the result into a consistent
      angular range, using the same angle units.
      $ theta_"turret" = op("wrap")(theta_g - theta_r) $
      #text(size: 10pt)[Here, #h(2pt)$theta_r$ is our robot heading.]
    ],
  )

  == From hundreds of shots to an equation
  Last season, we shot hundreds of balls from different field locations to
  find repeatable distance/speed pairs. We are reusing that calibration
  approach this season.

  #table(
    columns: (1fr, 1fr),
    table.header([Shoot and adjust], [Record a repeatable pair]),
    [
      We tried shots from different field locations, adjusting flywheel
      velocity until we could make shots consistently at each distance.
    ],
    [
      We recorded the distance and working velocity together only after
      repeated success, rather than treating one made shot as enough.
    ],
  )
  #v(8pt)
  #grid(
    columns: (1fr, 1fr),
    gutter: 16pt,
    align: top,
    assistance-point("Fit the points in Desmos")[
      We entered our distance/velocity pairs into Desmos, an online graphing
      tool. Fitting a curve to those points gave us an equation relating
      distance to flywheel velocity.
    ],
    block(fill: brand.pale, inset: 12pt, radius: 5pt)[
      #text(size: 12pt, weight: "bold", fill: brand.accent)[Turn distance into a code target]
      $ v_"flywheel" = f(d) $
      The equation gives our code a flywheel-speed target for a calculated
      distance, instead of just a list of tested positions.
    ],
  )
]

#let driver-assistance = [
  == Let the driver focus on the game
  We want our driver to focus on where to go and when to shoot, rather than
  perfectly lining up the whole robot with the goal. Our driver-assistance
  approach brings together turret aiming, flywheel adjustment, and a
  ready-to-shoot signal.

  #v(8pt)
  #align(center, image(
    "/assets/driver-assistance-concept.svg",
    width: 90%,
    alt: "Three conceptual illustrations: a turret aims independently of chassis direction; a flywheel represents distance-based speed adjustment; a light represents the readiness signal.",
  ))
  #v(6pt)
  #align(center, text(size: 10pt)[
    Our driver-assistance concept: aim, adjust, and signal.
    Schematic, not our robot's geometry or a sensor-wiring diagram.
  ])

  #v(10pt)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 16pt,
    align: top,
    assistance-point("Aim the turret")[
      Our auto-aiming turret reduces the need to position our chassis precisely
      in front of the goal. The shooter can aim without requiring the whole
      robot to face the goal perfectly.
    ],
    assistance-point("Adjust the flywheel")[
      Our flywheel control is designed to adjust speed automatically for the
      distance to the goal. We want our driver to move freely and find an open
      shot at different distances, rather than return to one fixed shooting
      position.
    ],
    assistance-point("Signal readiness")[
      The readiness light's role is to communicate when our robot is ready to
      shoot. It gives our driver one clear visual cue instead of asking them
      to interpret individual robot settings.
    ],
  )

  == One robot, shared behaviors
  We use the exact same underlying code in TeleOp and autonomous, on Red or
  Blue, and from different starting locations. We have learned to adapt our
  shared code to our driver's needs rather than maintain separate versions
  for each combination.

  #v(5pt)
  #block(width: 100%, inset: 10pt, stroke: (top: 1pt + brand.highlight, bottom: 1pt + brand.highlight))[
    #align(center)[
      #text(weight: "bold", fill: brand.accent)[Our match setup]
      #linebreak()
      Alliance #h(10pt)|#h(10pt) Starting position #h(10pt)|#h(10pt) Autonomous routine
    ]
  ]
  #v(6pt)
  #layout(size => {
    let scale = size.width / 720
    block(width: 100%, height: 95 * scale)[
      #place(top + left)[
        #image(
          "/assets/shared-behavior-flow.svg",
          width: 100%,
          alt: "A controller represents driver requests and a route icon represents autonomous requests. Both converge on one shared-code block, which controls a robot. Arrows show software flow, not wireless communication.",
        )
      ]
      #place(dx: 78 * scale, dy: 13 * scale)[
        #text(size: 11pt, weight: "bold", fill: brand.accent)[Driver request]
      ]
      #place(dx: 78 * scale, dy: 62 * scale)[
        #text(size: 11pt, weight: "bold", fill: brand.accent)[Autonomous request]
      ]
      #place(dx: 369 * scale, dy: 12 * scale)[
        #block(width: 151 * scale, height: 71 * scale)[
          #align(center + horizon)[
            #text(size: 11pt, weight: "bold", fill: brand.accent)[Shared robot behavior]
          ]
        ]
      ]
      #place(dx: 598 * scale, dy: 76 * scale)[
        #block(width: 110 * scale)[
          #align(center)[
            #text(size: 10pt, fill: brand.accent)[Our robot]
          ]
        ]
      ]
    ]
  })

  We maintain one codebase. A change to a shared behavior benefits every
  combination of alliance, starting position, and autonomous routine rather
  than requiring the same change in multiple copies.
]

// PROG-03: records/programming/README.md#flexible-autonomous-recipes.
// THINK-1A approach and CTL-1 software-function context; 6.3.2 Table 6-3
// and 6.3.7 Table 6-8. Configuration is a goal, not verified integration.
#let autonomous-recipes = [
  == Build around the alliance
  BIOBUZZ autonomous needs to adapt to different partnerships. We want our
  code to work like a *recipe we fill in* after learning what our partner
  can do, rather than rewriting it for each match.

  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 16pt,
    align: top,
    evidence-card("Solo")[Autonomous on our own.],
    evidence-card("Alliance")[Autonomous coordinated with a partner.],
    evidence-card("Leave & park only")[A routine focused only on leaving and parking.],
  )

  == Fill in the recipe before running
  Within each routine, our goal is to make these selections during setup
  *without changing our code*.

  #table(
    columns: (1.8in, 1fr),
    table.header([Setup selection], [What it changes]),
    [Alliance color],
    [Adapt the routine for our selected alliance color.],
    [Starting position],
    [Choose where our autonomous begins.],
    [Final park position],
    [Choose where we finish to fit our alliance's plan.],
  )

  #story-flow(
    block(width: 100%)[
      *Learn partner capabilities* \
      Understand the alliance's needs.
    ],
    block(width: 100%)[
      *Fill in our recipe* \
      Choose a routine, color, start, and park.
    ],
    block(width: 100%)[
      *Run the selected plan* \
      Reuse code with the chosen setup.
    ],
  )
  #v(6pt)
  #text(size: 10pt)[Conceptual pre-run workflow for our planned recipe setup.]

  == Adjust where we collect pollen
  We also need to make ball pickup locations easy to adjust when our partner
  does not have an autonomous routine that loads balls. Pickup planning
  should respond to what the alliance needs, not stay locked to one route.

  == Named positions make changes understandable
  Our autonomous code is based on *named field positions*. Meaningful names
  make it easier to read the routine, understand where the robot is going,
  and adjust it for our alliance partnership.

  We keep two kinds of flexibility distinct: selecting color, start, and final
  park at setup, and making pickup-location adjustments easy to understand.
  We are designing the recipe around both needs so the code remains readable
  as our partnerships change.

  #v(8pt)
  #evidence-card("Our aim: a useful alliance partner")[
    Keep autonomous readable, reuse its building blocks, and adapt our
    contribution to the partner we have.
  ]
]
