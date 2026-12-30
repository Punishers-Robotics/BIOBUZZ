#import "template.typ": portfolio, topic-page
#import "content/team.typ": introduction
#import "content/mechanical.typ": iterations, system-iterations
#import "content/outreach.typ": recruitment-mentoring, stem-awareness, community-awareness, fundraising
#import "content/programming.typ": driver-assistance, stationary-shooting, autonomous-recipes
#import "content/strategy.typ": game-strategy
#import "content/engineering.typ": engineering-process
#import "content/ai-workflow.typ": ai-workflow

#show: portfolio

#topic-page(
  "Meet the PUNISHERS",
  awards: "Inspire",
)[
  #introduction
]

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
  "Bring robotics to others",
  awards: "Reach / Inspire",
  notice: [
    *Our contribution:* introduce FIRST beyond competition and bring
    robotics activities to children and families.
  ],
)[
  #community-awareness
]

#topic-page(
  "Fund our season",
  awards: "Sustain (funding)",
  notice: [
    *Our contribution:* students present our robot and vision, seek community
    support, and help raise funds for our season.
  ],
)[
  #fundraising
]

#topic-page(
  "Finding our MVP (pollen)",
  awards: "Design / Think",
  notice: [
    *Our strategy:* V2 focuses 100% on pollen and maximizing hive tips in
    autonomous and TeleOp, with the whole alliance in mind.
  ],
)[
  #game-strategy
]

#topic-page(
  "Our Engineering Process",
  awards: "Think / Design",
  notice: [
    *Our process:* design the whole system, prove a complete scoring cycle,
    then improve the robot through strategy-led iterations.
  ],
)[
  #engineering-process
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

#topic-page(
  "Aim. Adjust. Signal.",
  awards: "Control / Think",
)[
  #driver-assistance
]

#topic-page(
  "Turn shots into targets",
  awards: "Think / Control",
)[
  #stationary-shooting
]

#topic-page(
  "Autonomous as a recipe",
  awards: "Think / Control",
  notice: [
    *Our goal:* select the routine, alliance color, start, and final park
    before running, without changing code.
  ],
)[
  #autonomous-recipes
]

#topic-page(
  "Our ideas. AI support.",
  awards: "Connect / Inspire",
  notice: [
    *Our approach:* we supply the facts and decisions. AI helps us adapt
    code and organize our story.
  ],
)[
  #ai-workflow
]
