#let record = read("../../records/outreach/fundraising/2027-01-23-night-at-the-movies.md")
#let field(label) = {
  let matches = record.matches(regex(
    "(?m)^\\*\\*" + label + ":\\*\\* ([^\\r\\n]+)\\r?$"
  ))
  assert(matches.len() == 1, message: "Expected one flyer field: " + label)
  let value = matches.first().captures.first().trim()
  assert(value != "", message: "Empty flyer field: " + label)
  value
}

#let date-parts = field("Event date").split("-").map(int)
#assert(date-parts.len() == 3, message: "Use YYYY-MM-DD for Event date.")
#let event-date = datetime(
  year: date-parts.at(0), month: date-parts.at(1), day: date-parts.at(2),
)
#let performers = range(1, 4).map(number => (
  name: field("Performer " + str(number) + " name"),
  credit: field("Performer " + str(number) + " credit"),
))
#let ink = rgb("#123D74")
#let gold = rgb("#C99A3C")
#let pale = rgb("#FFF8E8")
#let red = rgb("#9A2532")

#set document(title: field("Title"), author: "Punishers FTC Robotics Team #30579")
#set page(
  paper: "us-letter",
  margin: 0.17in,
  background: align(center + horizon, image(
    "assets/cinema-poster.png",
    width: 8.16in,
    height: 10.66in,
    fit: "cover",
  )),
)
#set text(font: "Space Grotesk", size: 11.5pt, fill: ink)
#set par(leading: 0.4em, justify: false)

#let heading = text(size: 50pt, weight: "bold")[#upper(field("Title"))]

#let schedule = grid(
  columns: (1fr, 1fr),
  column-gutter: 16pt,
  ..(
    ("Social time", "Social label"),
    ("Concert time", "Concert label"),
  ).map(labels => align(center, grid(
    columns: 1,
    row-gutter: 4pt,
    text(size: 22pt, weight: "bold")[#field(labels.at(0))],
    text(size: 13pt)[#field(labels.at(1))],
  ))),
)

#let venue = grid(
  columns: 1,
  row-gutter: 4pt,
  text(size: 18pt, weight: "bold")[#field("Venue")],
  text(size: 12pt)[#field("Venue organization")],
  text(size: 12pt)[#field("Address")],
)

#let lineup = align(center, block(width: 3.9in)[
  #grid(
    columns: 1,
    row-gutter: 12pt,
    ..performers.map(performer => align(center, grid(
      columns: 1,
      row-gutter: 5pt,
      text(size: 13pt, weight: "bold")[#performer.name],
      text(size: 9.5pt)[#performer.credit],
    ))),
  )
])

#let admission-panel = block(
  width: 100%, inset: 8pt, fill: pale, stroke: 1.5pt + gold, radius: 4pt,
)[
  #align(center)[
    #text(size: 18pt, weight: "bold", fill: red)[
      #upper(field("Admission")) #h(5pt)|#h(5pt) #upper(field("Offering"))
    ]
  ]
]

#let admission = grid(
  columns: 1,
  row-gutter: 6pt,
  admission-panel,
  text(size: 11.5pt, weight: "bold")[#field("Guest invitation")],
)

#let website-qr = align(center, grid(
  columns: 1,
  row-gutter: 4pt,
  text(size: 11.5pt)[#field("Website label")],
  link(field("Website URL"), image(field("Website QR"), width: 1.05in)),
))

#block(width: 100%, height: 10.66in)[
  #place(top + center, dy: 0.68in, block(width: 5.6in, height: 7.55in)[
    #align(center)[
      #set par(leading: 0.35em)
      #grid(
        columns: 1,
        rows: (auto, 1fr, auto, 1fr, auto, 1fr, auto, 1fr, auto, 1fr, auto, 1fr, auto, 1fr, auto),
        align(center, block(width: 4.5in)[
          #grid(
            columns: 1,
            row-gutter: 4pt,
            text(size: 12pt, weight: "bold", fill: red)[
              #let beneficiaries = field("Beneficiary").split(" & ")
              #beneficiaries.first()
              #for beneficiary in beneficiaries.slice(1) [
                #linebreak()& #beneficiary
              ]
            ],
          )
        ]),
        [],
        heading,
        [],
        text(size: 19pt, weight: "bold", fill: red)[
          #event-date.display("[weekday repr:long], [month repr:long] [day], [year]")
        ],
        [],
        venue,
        [],
        schedule,
        [],
        admission,
        [],
        website-qr,
        [],
        lineup,
      )
    ]
  ])
]
