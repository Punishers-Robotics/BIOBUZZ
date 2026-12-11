#import "template.typ": portfolio, topic-page
#import "content/mechanical.typ": choices, iterations, system-iterations

#show: portfolio

#topic-page(
  "Focus the first MVP",
  "Mechanical",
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
  "Mechanical",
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
  "Mechanical",
  awards: "Think",
  notice: [
    *Our approach:* we break the desired outcome into components, then test and
    refine each. We change the approach when a component is not meeting the goal.
  ],
)[
  #system-iterations
]
