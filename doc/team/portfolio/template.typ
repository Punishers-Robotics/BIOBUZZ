#let brand = (
  team: "The PUNISHERS",
  number: "30579",
  season: "2026-2027 BIOBUZZ",
  accent: rgb("#003683"),
  highlight: rgb("#0075C0"),
  pale: rgb("#EDF5FC"),
  ink: rgb("#171C24"),
)

#let portfolio(body) = {
  set document(title: "BIOBUZZ portfolio prototype", author: brand.team)
  set page(
    paper: "us-letter",
    margin: (x: 0.65in, y: 0.7in),
    header: context grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      text(size: 10pt, weight: "bold", fill: brand.accent)[#brand.team / #brand.number],
      block(fill: brand.accent, inset: (x: 10pt, y: 5pt), radius: 5pt)[
        #text(size: 10pt, fill: white, weight: "bold")[
          Page #counter(page).display("1")
        ]
      ],
    ),
    footer: context [
      #set text(size: 10pt, fill: brand.accent)
      #brand.season #h(1fr) WORKING DRAFT
    ],
  )
  set text(font: "Space Grotesk", size: 11pt, fill: brand.ink)
  set par(leading: 0.65em)
  set heading(numbering: none)
  show heading.where(level: 1): set text(size: 28pt, weight: "bold")
  show heading.where(level: 1): set block(above: 12pt, below: 10pt)
  show heading.where(level: 2): set text(size: 16pt, fill: brand.accent)
  show heading.where(level: 2): set block(above: 14pt, below: 6pt)
  show heading.where(level: 3): set text(size: 12pt, fill: brand.accent)
  set table(
    inset: 6pt,
    stroke: (left: none, right: none, top: none, bottom: 0.4pt + brand.highlight),
    fill: (_, y) => if y == 0 { brand.accent } else if calc.odd(y) { brand.pale },
  )
  show table.cell.where(y: 0): set text(fill: white, weight: "bold")
  show figure.caption: set text(size: 10pt)
  body
}

#let topic-page(
  title,
  subject,
  body,
  awards: none,
  notice: [
    *Prototype only.* Prompts and placeholders below are not team accomplishments
    or verified award evidence.
  ],
) = page[
  #grid(
    columns: (auto, 1fr),
    gutter: 16pt,
    align: (left + horizon, right + horizon),
    block(
      fill: brand.highlight,
      inset: (x: 10pt, y: 5pt),
      radius: 4pt,
    )[
      #text(size: 10pt, weight: "bold", fill: white)[Subject: #subject]
    ],
    if awards != none {
      text(size: 10pt, fill: brand.accent)[Award connection: #awards]
    },
  )
  #heading(level: 1)[#title]
  #block(
    fill: brand.pale,
    inset: 9pt,
    width: 100%,
    radius: 5pt,
    stroke: (left: 3pt + brand.highlight),
  )[
    #notice
  ]
  #body
]

#let evidence-card(label, body) = block(
  width: 100%,
  fill: brand.pale,
  inset: 12pt,
  radius: 5pt,
  stroke: (left: 3pt + brand.highlight),
)[
  #text(weight: "bold", fill: brand.accent)[#label]

  #body
]

#let comparison(left, right) = grid(
  columns: (1fr, 1fr),
  gutter: 16pt,
  left,
  right,
)

#let story-flow(first, second, third) = grid(
  columns: (1fr, auto, 1fr, auto, 1fr),
  gutter: 7pt,
  align: horizon,
  first,
  text(size: 18pt, fill: brand.highlight, sym.arrow.r),
  second,
  text(size: 18pt, fill: brand.highlight, sym.arrow.r),
  third,
)

#let photo-panel(caption, source: none) = figure(
  if source == none {
    rect(width: 100%, height: 1.8in, fill: brand.pale, stroke: brand.accent)[
      #align(center + horizon)[Photo or diagram placeholder]
    ]
  } else {
    image(source, width: 100%, height: 1.8in, fit: "contain")
  },
  caption: caption,
)
