// TEAM-02: records/team/ai-assisted-workflow.md and programming reuse account.
// CON-1 learning-goal/action context, 6.3.3 Table 6-4; INS-4 communication
// context, 6.3.1 Table 6-2. No skill assessment or standards certification.
#import "../template.typ": brand, story-flow

#let workflow-step(label, detail) = block(
  width: 100%,
  height: 76pt,
  inset: 10pt,
  fill: brand.pale,
  stroke: 0.6pt + brand.highlight,
  radius: 5pt,
)[
  #text(weight: "bold", fill: brand.accent)[#label]

  #detail
]

#let communication(label) = block(
  width: 100%,
  height: 44pt,
  inset: 7pt,
  stroke: 0.6pt + brand.highlight,
  radius: 5pt,
)[
  #align(center + horizon)[#text(weight: "bold", fill: brand.accent)[#label]]
]

#let ai-workflow = [
  == Reuse code. Keep the learning.
  We use AI to help move last season's code to this year's robot and adjust
  it for new subsystems. Our *commands-and-subsystems* organization lets us
  build on earlier work instead of starting over.

  == One source, many uses
  Students provide the experiences, facts, and decisions. We capture them in
  *Markdown records beside our robot code*. AI helps us bring that content
  together and format it for different audiences.

  #grid(
    columns: 1,
    row-gutter: 8pt,
    story-flow(
      workflow-step("Student content")[Activities, observations, and choices.],
      workflow-step("Repository records")[One shared factual source in BIOBUZZ.],
      workflow-step("AI-assisted drafts")[Organize, adapt, and format for the audience.],
    ),
    align(center, text(size: 18pt, fill: brand.highlight)[#sym.arrow.b]),
    grid(
      columns: (1fr, 1fr, 1fr, 1fr, 1fr),
      gutter: 8pt,
      communication("Portfolio"),
      communication("Speech"),
      communication("Q&A"),
      communication("Grant writing"),
      communication("Engagement write-ups"),
    ),
  )
  #v(6pt)
  #text(size: 10pt)[
    One source can support many formats: our portfolio, speech, and Q&A
    are examples; grants and engagement write-ups are additional possibilities.
  ]

  == Professional tools. Student ownership.
  We use *GitHub Copilot and VS Code with GPT-based models* and industry-standard
  practices such as modular code, reuse, and Git version control.
  Keeping documentation and publishing sources in the same repository as
  our code centralizes information and lets us track changes.

  #table(
    columns: (1.8in, 1fr),
    table.header([Skill we practice], [How we use it]),
    [Give AI useful context],
    [Supply our own facts and explain the audience and purpose.],
    [Maintain shared sources],
    [Keep factual records separate from the formats we create from them.],
    [Work with version control],
    [Keep code and documentation together and track changes with Git.],
  )

  == More attention for the work
  This approach lets us focus more of our attention on team activities and
  the robot, rather than assembling and formatting the same information
  repeatedly. It also helps us develop AI skills for a *professional technical
  environment*. Our content and decisions remain ours.

  #v(10pt)
  #text(size: 10pt)[
    *AI assistance:* GitHub Copilot with GPT-based models helped organize
    and format team-supplied content. The workflow diagram is conceptual.
  ]
]
