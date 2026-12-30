// TEAM-01: records/team/README.md (mission, GEAR, ESP) and records/team/team-roles.md.
// INS-3 context: manual 6.3.1, Table 6-2; defined expectations, not proven outcomes.
#import "../template.typ": brand, photo-reserve

#let principle(label, body) = block(
  width: 100%,
  breakable: false,
)[
  #align(top + left)[
    #grid(
      columns: 1,
      row-gutter: 6pt,
      text(size: 12pt, weight: "bold", fill: brand.accent)[#label],
      body,
    )
  ]
]

#let esp-chevron(label, body) = layout(size => {
  let height = 1in
  let point = 16pt
  block(width: 100%, height: height, breakable: false)[
    #place(top + left, polygon(
      fill: brand.accent,
      stroke: none,
      (0pt, 0pt),
      (size.width - point, 0pt),
      (size.width, height / 2),
      (size.width - point, height),
      (0pt, height),
      (point, height / 2),
    ))
    #align(center + horizon)[
      #block(width: size.width - 40pt)[
        #set text(fill: white)
        #grid(
          columns: 1,
          row-gutter: 6pt,
          align: center,
          text(size: 12pt, weight: "bold")[#label],
          block(height: 30pt)[#align(top + center)[#body]],
        )
      ]
    ]
  ]
})

#let introduction = [
  #grid(
    columns: (2.3in, 1fr),
    gutter: 16pt,
    align: top,
    photo-reserve(height: 1.65in)[Team photo.],
    [
      #text(size: 12pt, weight: "bold", fill: brand.accent)[Our mission]
      #linebreak()
      Build a world class robotics program in the FM area that inspires youth
      to learn real-life STEM and professional skills through healthy and fun
      competition.

      We strive for excellence, compete with gracious professionalism,
      partner with professional mentors, and serve our local and virtual community.

      Our *GEAR* principles guide how we put this mission into practice.
    ],
  )

  #v(0pt)
  #grid(
    columns: (1fr, 2.1in, 1fr),
    gutter: 16pt,
    align: horizon,
    grid(
      columns: 1,
      row-gutter: 16pt,
      principle("G = Growth Mindset")[
        Stay curious. Experiment, ask questions, and learn from mistakes.
      ],
      principle("E = Excellence")[
        Give our best effort and work toward our potential.
      ],
    ),
    block(width: 2.1in, height: 2.1in)[
      #place(center + horizon)[
        #image("/assets/gear-principles.svg", width: 2.1in, alt: "GEAR: Growth Mindset and Excellence on the left; Accountability and Reach out on the right.")
      ]
      #place(center + horizon)[
        #text(size: 22pt, weight: "bold", fill: brand.accent)[GEAR]
      ]
    ],
    grid(
      columns: 1,
      row-gutter: 16pt,
      principle("A = Accountability")[
        Own responsibilities, follow through, and ask for help early.
      ],
      principle("R = Reach out")[
        Share knowledge, help other teams, and serve our community.
      ],
    ),
  )

  == Confidence before responsibility
  With many new team members this year, it has been a season of new learning for many of us.
  We use *ESP* to build students' confidence before handing over responsibilities.

  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 8pt,
    esp-chevron("Explain")[Coaches and mentors explain the task.],
    esp-chevron("Show")[They demonstrate the skill.],
    esp-chevron("Practice")[Students practice before taking responsibility.],
  )

  == Working together
  Our captain is our technical lead across mechanical and programming and will
  represent us as spokesperson at competitions. He works in tandem with our
  coaches and mentors, who help direct the rest of our team's work toward shared
  team goals.

  #grid(
    columns: (1fr, 1fr),
    gutter: 16pt,
    align: top,
    table(
      columns: (auto, 1fr),
      align: left + top,
      table.header([*Crew*], [*Season responsibilities*]),
      [*Business*],
      [Marketing, fundraising, and outreach with mentors and coaches.],
      [*Mechanical*],
      [Robot design and build, prototypes, parts, CAD, and 3D printing.],
      [*Programming*],
      [Robot code, autonomous routines, driver assists, sensors, and controls.],
    ),
    table(
      columns: (auto, 1fr),
      align: left + top,
      table.header([*Role*], [*At competition*]),
      [*Drive*], [Strategy, practice, and controls feedback.],
      [*Pit*], [Tools, batteries, travel setup, and pre-match checklists.],
      [*Scouting*], [Strategy research, alliance/opponent analysis, and partner communication.],
    ),
  )
]
