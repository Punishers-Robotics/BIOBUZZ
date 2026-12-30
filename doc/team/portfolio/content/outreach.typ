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
// Additional Dec 18 intake: fundraising/2026-03-31-fm-engineering-presentation.md;
// recruitment/2026-04-28-capstone-ftc-discussion.md;
// recruitment/2026-06-03-capstone-academy-presentation.md;
// stem-awareness/2026-02-19-nativity-presentation.md;
// fundraising/2026-02-24-fargo-kiwanis-presentation.md;
// stem-awareness/2026-02-28-nd-homeschool-conference.md;
// fundraising/2026-02-20-bobcat-presentation.md;
// fundraising/2026-03-27-fargo-jet-center-presentation.md;
// stem-awareness/2026-06-29-hoeven-staff-funding-discussion.md.
// REA-1/3 and SUS-1 context; no new-team, mentor, or funding-award inference.
// Dec 18 photo sources: records/assets/README.md, seven-photo outreach batch.
// User selected additional photos and allowed a fourth outreach page.
// Dec 24: mentoring/README.md records prior-season recruitment context and
// future kit-based mentoring/onboarding; not another current-season event.
// Dec 24: recruitment/2026-05-02-wday-recruiting-night.md; user-selected
// Community placement. REA-1/3 context only, no broadcast reach or REA-2 result.

#import "../template.typ": brand, evidence-card, photo-panel, photo-story

#let recruitment-mentoring = [
  == Recruitment
  #photo-story(
    photo-panel(
      source: "/assets/midwest-kidfest-booth.jpg",
      height: 1.55in,
      alt: "Our shared outdoor robotics booth beneath a canopy.",
    )[Our shared booth introduced visitors to FTC.],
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

  === Encourage a new FTC team
  Our goal was to help Capstone form an FTC team. We did not start one, but
  shared the vision of the program and may have the opportunity in the future.

  #grid(
    columns: (1.7in, 1fr, 1.7in, 1fr),
    gutter: 16pt,
    align: top,
    photo-panel(
      source: "/assets/capstone-headmaster.jpg",
      height: 1.4in,
      alt: "Three people posed indoors with our robot at the Capstone headmaster meeting.",
    )[Our robot at the headmaster meeting.],
    [
      *Capstone / April 28, 2026*

      We met with the headmaster about the possibility of starting an FTC team there.
    ],
    photo-panel(
      source: "/assets/capstone-academy-presentation.jpg",
      height: 1.4in,
      alt: "Our robot presentation to a seated audience in a gym.",
    )[We introduced FTC to the Capstone audience.],
    [
      *Capstone Academy / June 3, 2026*

      We presented the possibility of their own FTC team to the headmaster,
      interested students and parents (about 15 people total).
    ],
  )

  == Mentoring
  #photo-story(
    photo-panel(
      source: "/assets/fll-mentoring.jpg",
      height: 2.8in,
      alt: "Robot presentation at the West Fargo Fire Station.",
    )[We shared our robot at the FLL session.],
    [
      #text(weight: "bold", fill: brand.accent)[Move from explanation to practice]
      #linebreak()
      *West Fargo Fire Station / November 17, 2026*

      We brought computers and LEGO kits borrowed from NDSU to teach 15 FIRST LEGO League (FLL)
      students how to program their robots. Our two-hour session combined
      instruction with 1.5 hours of hands-on mentoring.

      *Our contribution:* 5 BIOBUZZ students helped the learners,
      with 5 mentors also present.

      Participants and coaches told us the students enjoyed the event.
      We see these accessible sessions as an opportunity for future mentoring
      and hope to use similar kits to introduce our own new FTC students
      to robotics.

      *Last-season context:* A similar presentation last season helped bring
      one student onto this year's team.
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
        height: 2.65in,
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
        height: 2.65in,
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

#let community-awareness = [
  == Introduce robotics beyond competition
  #photo-story(
    photo-panel(
      source: "/assets/nativity-presentation.jpg",
      height: 1.8in,
      alt: "Our robot presentation at the front of a gym with a seated school audience.",
    )[We brought our robot to Nativity.],
    [
      #text(weight: "bold", fill: brand.accent)[Make FTC approachable]
      #linebreak()
      *Nativity / February 19, 2026*

      We presented to *100+ third- through fifth-grade students and teachers*,
      including a question-and-answer session. Our robot brought robotics
      into a school setting where students could ask us questions.
    ],
  )

  == Bring FIRST to more audiences
  // Dec 24: user-supplied Hoeven office photo; event remains a staff meeting.
  #grid(
    columns: (1.6in, 1fr),
    gutter: 16pt,
    align: top,
    photo-panel(
      source: "/assets/hoeven-office-visit.jpg",
      height: 1.2in,
      alt: "Our group posed beneath a mounted mountain lion during the office visit.",
    )[Hoeven's office visit.],
    [
      *ND Homeschool conference / February 28, 2026* \
      We presented our robotics program as part of the conference.

      *Washington, DC / June 29, 2026* \
      We met in person with Senator Hoeven's staff about FTC and FIRST,
      asking them to consider broader funding benefiting the state.
    ],
  )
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

      During our one-hour visit, we demonstrated our robot and read a story.
      Robotics families helped two children with a craft. Our group included
      six students, five mentors/coaches, and two robotics grandparents.

      We left *10 STEM kits and 20 gift bags* for future use, split into
      10 bags for older children and 10 for younger children.
    ],
  )
  #v(5pt)
  #text(size: 10pt)[
    Our visitors included two patients, three siblings, four adult family
    members, and nursing staff.
  ]

  #v(8pt)
  #photo-story(
    photo-panel(
      source: "/assets/wday-recruiting-night.jpg",
      height: 1.6in,
      alt: "A camera operator filming a gathering with tables and a lectern at our recruiting night.",
    )[WDAY visited our BIOBUZZ recruiting night.],
    [
      #text(weight: "bold", fill: brand.accent)[Share our vision for the FM area]
      #linebreak()
      *BIOBUZZ recruiting night / May 2, 2026*

      WDAY came to do a piece on our team and our vision for robotics in
      the FM area. Through recruiting nights and opportunities to share
      our story, we continue working to raise awareness of STEM and FIRST.
      We want to make a lasting difference in our community.
    ],
  )

]

#let fundraising = [
  == Fundraising
  #photo-story(
    photo-panel(
      source: "/assets/american-crystal-sugar.jpg",
      height: 1.1in,
      alt: "Group holding an American Crystal Sugar presentation check for 2500 dollars.",
    )[American Crystal Sugar: separate \$2,500 support.],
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

  == Fundraising outreach
  #table(
    columns: (auto, 1fr),
    inset: 4pt,
    table.header([2026], [Our presentation and request]),
    [Feb 20],
    [*Bobcat, Fargo campus:* three students presented our robot and vision to 20+ employees, helping us obtain funding.],
    [Feb 24],
    [*Fargo Kiwanis:* our students shared our robot, vision, and FTC with 30+ members to encourage support.],
    [Mar 27],
    [*Fargo Jet Center:* four team members sought donations, with mentorship as a secondary aim.],
    [Mar 31],
    [*FM Engineering group:* we presented to encourage continued financial support and mentoring involvement.],
  )

  #v(10pt)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 16pt,
    align: top,
    photo-panel(
      source: "/assets/bobcat-presentation.jpg",
      height: 1.35in,
      alt: "Our robot presentation in a Bobcat conference room.",
    )[We presented our robot and vision at Bobcat.],
    photo-panel(
      source: "/assets/fargo-kiwanis-presentation.jpg",
      height: 1.35in,
      alt: "Our robot demonstration to a seated adult audience at Fargo Kiwanis.",
    )[We shared our robot with Fargo Kiwanis.],
    photo-panel(
      source: "/assets/fargo-jet-center-group.jpg",
      height: 1.35in,
      alt: "Four people posed overlooking an aircraft hangar at Fargo Jet Center.",
    )[Our group at Fargo Jet Center.],
  )
]
