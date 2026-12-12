#let brand = (
  team: "The PUNISHERS",
  number: "30579",
  season: "2026-2027 BIOBUZZ",
  accent: rgb("#003683"),
  highlight: rgb("#0075C0"),
  pale: rgb("#EDF5FC"),
  orange-text: rgb("#ff9900"),
  orange-highlight: rgb("#ffbd59"),
  ink: rgb("#171C24"),
)

#let page-header(title: none, awards: none) = {
  let identification = align(right, grid(
    columns: 1,
    align: right,
    row-gutter: 7pt,
    block(fill: brand.orange-highlight, inset: (x: 10pt, y: 5pt), radius: 5pt)[
      #text(size: 11pt, fill: black, weight: "bold")[
        PUNISHERS \##brand.number #h(3pt)|#h(3pt) #counter(page).display("1")
      ]
    ],
    if awards != none {
      text(size: 10pt, fill: brand.accent)[Award connection: #awards]
    },
  ))
  if title == none {
    identification
  } else {
    grid(
      columns: (1fr, auto),
      gutter: 16pt,
      align: top,
      {
        show heading.where(level: 1): set block(above: 0pt, below: 0pt)
        heading(level: 1)[#title]
      },
      identification,
    )
  }
}

#let portfolio(body) = {
  set document(title: "BIOBUZZ portfolio prototype", author: brand.team)
  set page(
    paper: "us-letter",
    margin: (x: 0.25in, top: 0.9in, bottom: 0.7in),
    // Include descender allowance for at least 12pt of visible body clearance.
    header-ascent: 14pt,
    header: context page-header(),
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
  body,
  awards: none,
  notice: none,
) = {
  set page(header: context page-header(title: title, awards: awards))
  page[
    #if notice != none { block(
      fill: brand.pale,
      inset: 9pt,
      width: 100%,
      radius: 5pt,
      stroke: (left: 3pt + brand.highlight),
    )[#notice] }
    #body
  ]
}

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

#let photo-panel(caption, source: none, height: 1.8in, alt: none) = layout(size => {
  let photo-width = if source == none {
    size.width
  } else {
    let natural = measure(image(source))
    calc.min(size.width, height * (natural.width / natural.height))
  }
  block(
    width: photo-width,
    breakable: false,
    grid(
      columns: 1,
      row-gutter: 6pt,
      if source == none {
        photo-reserve(caption, height: height)
      } else {
        image(source, width: photo-width, alt: alt)
      },
      align(center, text(size: 10pt)[#caption]),
    ),
  )
})

#let photo-reserve(purpose, height: 1.65in) = block(
  width: 100%,
  height: height,
  fill: brand.pale,
  stroke: 0.6pt + brand.highlight,
  radius: 5pt,
)[
  #align(center + horizon)[
    #text(size: 10pt, fill: brand.accent)[PHOTO]
  ]
]

#let photo-story(visual, body) = grid(
  columns: (2.05in, 1fr),
  gutter: 16pt,
  align: top,
  visual,
  body,
)
