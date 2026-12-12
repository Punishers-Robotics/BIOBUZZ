#import "template.typ": portfolio, topic-page
#import "content/mechanical.typ": choices, iterations, system-iterations
#import "content/outreach.typ": recruitment-mentoring, stem-awareness, community-fundraising

#show: portfolio

#topic-page(
  "Invite. Teach. Support.",
  awards: "Reach / Connect",
  notice: [
    *Our purpose:* invite youth into FTC and share skills through
    hands-on help. We distinguish opportunities to participate from
    confirmed recruitment.
  ],
)[
  #recruitment-mentoring
]

#topic-page(
  "Share what we learn",
  awards: "Connect / Reach",
  notice: [
    *Our contribution:* students share technical experience with other FTC
    teams so they can build on our learning.
  ],
)[
  #stem-awareness
]

#topic-page(
  "Serve and support",
  awards: "Inspire / Sustain (funding)",
  notice: [
    *Our contribution:* bring robotics activities to our community and
    involve students in raising funds for our season.
  ],
)[
  #community-fundraising
]

#topic-page(
  "Focus the first MVP",
  awards: "Think",
  notice: [
    *Our choice:* pollen-only intake and shooting for the first minimum viable
    product (MVP), favoring simplicity and readiness over the highest performance rating.
  ],
)[
  #choices
]

#topic-page(
  "Print direction mattered",
  awards: "Think",
  notice: [
    *Our lesson:* changing how we printed the hood slightly reduced backspin.
    It did not solve the problem, so we changed the mechanism.
  ],
)[
  #iterations
]

#topic-page(
  "Refine the whole system",
  awards: "Think",
  notice: [
    *Our approach:* we break the desired outcome into components, then test and
    refine each. We change the approach when a component is not meeting the goal.
  ],
)[
  #system-iterations
]
