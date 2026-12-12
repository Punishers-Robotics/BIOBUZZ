// OUT-01..05: records are relative to doc/team; all remain draft/reported.
// OUT-01: records/outreach/stem-awareness/2026-06-05-midwest-kidfest.md.
// REA-1 / REA-3: manual 6.3.4, Table 6-5; no REA-2 recruitment result.
// OUT-02: records/outreach/mentoring/2026-11-17-fll-programming-session.md.
// CON-3: manual 6.3.3, Table 6-4; one session, not a sustained program.
// OUT-03: records/outreach/stem-awareness/2026-10-17-field-awareness-presentation.md;
// 2026-11-14-3d-printing-presentation.md; 2026-11-14-ndeavor-media-interview.md.
// CON-3 / REA-3: knowledge sharing, not measured adoption or media reach.
// OUT-04: records/outreach/community-service/2026-12-09-sanford-childrens-hospital-visit.md.
// Inspire values context, not proof of INS-3 / INS-2.
// OUT-05: records/outreach/fundraising/2026-11-10-kiwanis-honey-fundraiser.md;
// 2026-12-11-fundraising-snapshot.md. SUS-1 context only; no SUS-2 process claim.

#import "../template.typ": brand, evidence-card, photo-panel, photo-reserve, photo-story

#let recruitment-mentoring = [
  == Recruitment
  #photo-story(
    photo-reserve[
      Midwest Kidfest: our students showing a robot and talking with visitors.
      Approved photo still needed.
    ],
    [
      #text(weight: "bold", fill: brand.accent)[Invite youth into FTC]
      #linebreak()
      *Midwest Kidfest / June 5, 2026*

      We shared a booth with Central Cass FTC teams to show our robots,
      answer questions, and encourage youth to get involved in FTC robotics.
      A community event let us introduce FTC beyond a competition setting.

      *Our contribution:* 7 students and 5 mentors contributed 61.25 combined
      volunteer hours, including 36.5 student hours.
    ],
  )

  == Mentoring
  #photo-story(
    photo-panel(
      source: "/assets/fll-mentoring.jpg",
      height: 1.9in,
      alt: "Robot presentation at the West Fargo Fire Station.",
    )[We shared our robot at the FLL session.],
    [
      #text(weight: "bold", fill: brand.accent)[Move from explanation to practice]
      #linebreak()
      *West Fargo Fire Station / November 17, 2026*

      We brought computers and LEGO kits to teach 15 FIRST LEGO League (FLL)
      students how to program their robots. Our two-hour session combined
      instruction with 1.5 hours of hands-on mentoring.

      *Our contribution:* 5 BIOBUZZ students helped the learners,
      with 5 mentors also present.
    ],
  )
]

#let stem-awareness = [
  == STEM awareness
  At FTC Learning Days at NDeavor, we shared practical lessons with other
  local teams, including teams we compete with. Our purpose was to help them
  build on our experience: Gracious Professionalism through knowledge sharing.

  #v(6pt)
  #grid(
    columns: (1fr, 1fr),
    gutter: 16pt,
    align: top,
    [
      #text(size: 12pt, weight: "bold", fill: brand.accent)[Localization 101]
      #linebreak()
      #text(size: 10pt)[October 17, 2026 / 30 minutes]

      Cooper (student) and Paul (mentor) used a slide deck to explain
      odometry, localization, and Pedro Pathing. We shared lessons to help
      other teams begin using these tools for their autonomous programs
      (OpModes).

      #photo-panel(
        source: "/assets/localization-presentation.jpg",
        height: 1.75in,
        alt: "Two presenters beside a slide about measuring motion, estimating position, and autonomous actions.",
      )[We explained how motion measurements support autonomous navigation.]
    ],
    [
      #text(size: 12pt, weight: "bold", fill: brand.accent)[3D Printing Tips & Tricks]
      #linebreak()
      #text(size: 10pt)[November 14, 2026 / 30 minutes]

      Clark and Cooper (students) covered materials, print orientation for
      strength and stability, nozzle choices, safety, print success, and
      rapid design iteration. Our estimated audience was about 25 or more
      students and coaches.

      #photo-panel(
        source: "/assets/3d-printing-presentation.jpg",
        height: 1.75in,
        alt: "Two students presenting 3D-printing slides to a seated audience.",
      )[We explained our printing workflow with slides and examples.]
    ],
  )

  #v(8pt)
  #evidence-card("Making experience useful to other teams")[
    We connected our talks to practical challenges: autonomous navigation and
    making useful printed parts.
  ]

  #v(8pt)
  #text(size: 10pt)[
    *Another awareness activity / November 14:* a coach discussed NDeavor's
    equipment support with local media while our robot operated for the cameras.
  ]
]

#let community-fundraising = [
  == Community
  #photo-story(
    photo-panel(
      source: "/assets/sanford-group.jpg",
      height: 1.5in,
      alt: "Group with the team robot during the Sanford visit.",
    )[Our group and robot during the Sanford visit.],
    [
      #text(weight: "bold", fill: brand.accent)[Bring robotics to children and families]
      #linebreak()
      *Sanford Children's Hospital / December 9, 2026*

      During our one-hour visit, we demonstrated our robot and read a story;
      robotics families then helped two children with a craft.
      Six students, five mentors/coaches, and two robotics grandparents
      attended with our team.

      We left *10 STEM kits and 20 gift bags* for future use, split into
      10 bags for older children and 10 for younger children.
    ],
  )
  #v(5pt)
  #text(size: 10pt)[
    Two patients, three siblings, four adult family members, and nursing staff
    attended. Supplies left are not additional people already reached.
  ]

  == Fundraising
  #photo-story(
    photo-panel(
      source: "/assets/american-crystal-sugar.jpg",
      height: 1.1in,
      alt: "Group holding an American Crystal Sugar presentation check for 2500 dollars.",
    )[Additional donor support: American Crystal Sugar, \$2,500.],
    [
      #text(weight: "bold", fill: brand.accent)[Students help fund our season]
      #linebreak()
      *Kiwanis / November 10, 2026*

      Clark and Cooper introduced our team, BIOBUZZ, and our honey fundraiser
      to a meeting of 50 people. With two mentors present, they sold
      *about \$600 of honey* to support our season funds.

    ],
  )
  #v(7pt)
  #text(weight: "bold", fill: brand.accent)[Where our funding comes from]
  #linebreak()
  #text(size: 10pt)[Our December 11 accounting snapshot; income, not net proceeds.]
  #v(5pt)
  #grid(
    columns: (1fr, 1fr),
    gutter: 16pt,
    {
      set text(size: 10pt)
      table(
        columns: (1fr, auto),
        align: (left, right),
        inset: 4pt,
        table.header([Income source], [Recorded]),
        [Organization donations], [\$10,425.00],
        [Personal donations], [\$7,092.00],
        [Team member fees], [\$1,070.40],
        [Fundraising events], [\$534.29],
        [*Total recorded income*], [*\$19,121.69*],
      )
    },
    {
      set text(size: 10pt)
      table(
        columns: (1fr, auto),
        align: (left, right),
        inset: 4pt,
        table.header([Organization], [Included at left]),
        [Kiwanis], [\$3,000.00],
        [Microsoft (3 entries)], [\$2,775.00],
        [Marvin Windows], [\$2,500.00],
        [Midco], [\$1,000.00],
        [Bobcat], [\$1,000.00],
        [Houston Engineering], [\$150.00],
        [*Organization subtotal*], [*\$10,425.00*],
      )
    },
  )
]
