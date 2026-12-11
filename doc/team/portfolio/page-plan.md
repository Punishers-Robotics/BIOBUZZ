# BIOBUZZ portfolio: starting story map and page budget

**Planning baseline recorded:** November 22, 2026  
**Season:** 2026-2027 BIOBUZZ  
**Primary targets:** Inspire and Think  
**Status:** Provisional starting map; not a final page allocation or event approval  
**Target event and content cutoff:** Not yet recorded

This captures the initial planning discussion as a goal for editorial and Typst
work. It describes proposed subjects, not activities or results already documented.
Read the [official requirements](../requirements/README.md),
[editorial guide](editorial-guide.md), and [review guide](review-guide.md).

## Purpose and limits

Build an evidence-backed story of students' engineering journey, team development,
and community contribution. Use award language clearly when supported, without
forcing every activity into an award or repeating the same evidence.

**Reader-first priority:** Design for judges reading many portfolios before an
event. Plan a clear takeaway, connected story, and explanatory pictures and
diagrams, not just a page of compressed text. Follow the
[busy-reader guidance](editorial-guide.md#design-for-a-busy-reader).
This is a team editorial standard, not an official page or image quota.

Plan for one identification cover and **at most 15 content pages**. Fifteen is
a maximum, not a target to fill. Cover material does not count as award evidence.
The page numbers below refer to content pages; physical PDF page numbers will
include the cover. Final positions may change as evidence and layout develop.

## Provisional budget

| Content pages | Budget | Main purpose | Potential award connections |
|---|---|---|---|
| Cover | Separate | Team number, season/event identification, and approved branding | Identification only; no exclusive award evidence |
| 1 | 1 page | Team introduction, season objectives, and student contributions | Inspire |
| 2-4 | 3 pages | Outreach strategy, recruitment, STEM relationships, and supported outcomes | Reach, Connect |
| 5-6 | 2 pages | Sustainability, progress tracking, leadership development, and organizational risk management | Sustain, Inspire |
| 7 | 1 page | Whole-robot overview and design aligned with game strategy | Design |
| 8-10 | 3 pages | Mechanical alternatives, iterations, tests, calculations where relevant, and applied learning | Think, Innovate, Design |
| 11-13 | 3 pages | Programming/control architecture, external feedback, development, and reliability | Think, Control |
| 14-15 | Up to 2 pages | Reserve for the strongest evidence or a topic needing more room | Allocate only after reviewing evidence |

The base allocation is 13 content pages plus up to two reserve pages.
Reallocate deliberately; do not create filler, duplicate summaries, or shrink
text to preserve an arbitrary slot.

These connections are candidates, not a claim of criterion coverage. Not every
outreach category or award needs a dedicated page. Fundraising, mentoring,
recruitment, awareness, and service earn space through relevant supported evidence.
Likewise, calculations and external-feedback narratives belong only where the
team actually used them.

Inspire needs documentary strengths across MCI, Team Attributes, and Think.
Evaluate all six supporting awards, but choose supporting paths with humans after
examining evidence. Think's four qualifying topics are alternatives, not four
mandatory pages.

## Turn ideas into stories

For each existing team idea, create an entry in the register below before
assigning a final page or implementing a layout. A story can support several
criteria or use more than one page. Use a stable story ID independent of page
number, so reallocation does not lose its evidence history.

Use the main-claim field for the reader's takeaway and the visual/layout field
for how to explain it. Before drafting or substantially revising a story, outline
its reading sequence and identify proposed visual sources, captions, and missing
assets using the editorial guide's planning fields. A proposed photo is not
available evidence until supplied and checked; do not mark it ready by assumption.
No new stories or page allocations are selected by this guidance.

The first selected story is now in draft layout. Links to subject overviews
are navigation aids, not proof of accomplishments:
[mechanical](../records/mechanical/README.md),
[programming](../records/programming/README.md),
[outreach](../records/outreach/README.md),
[team development](../records/team/README.md), and
[strategy](../records/strategy/README.md).

| Story ID and proposed title | Main claim to support | Source records and evidence status | Award/criterion IDs | Proposed page/space | Best visual or layout | Missing information and next human action | Planning state |
|---|---|---|---|---|---|---|---|
| MECH-01: Strategy into design | Focus the first MVP using explicit tradeoffs, then refine components in response to problems | [Matrix](../records/strategy/2026-09-26-first-mvp-design-matrix.md) (image transcribed; arithmetic checked); [component history](../records/mechanical/README.md#system-design-approach-and-component-iterations), [hood photo](../records/mechanical/README.md#hood-iterations-print-direction-and-thickness) and [final counter-roller photo](../records/mechanical/README.md#final-hood-design-shared-motor-counter-roller) (photos inspected and publication permitted; backspin outcomes reported), [game strategy](../records/strategy/game-strategy.md), and [V1 status](../records/strategy/README.md#v1-mvp-requirements-and-status) (reported, not independently verified) | THINK-1A/B/C/D and THINK-2; manual 6.3.2, Table 6-3. Other MCI paths not selected | User-authorized three-page draft, physical pages 1-3 without cover; final slot within mechanical pages 8-10 remains provisional | Page 1: goal/choice flow, weighted-total chart, weights and tradeoffs. Page 2: both hood/final-design photos, explicit upright/horizontal versus lying-down/vertical print explanation, shared-motor/twice-speed account. Page 3: other component iterations, learning and validation | Human accuracy review; intake photos; student contributions; dates and before/after evidence. Do not treat this draft as event-ready | Draft layout |

Planning states are `Idea`, `Awaiting documentation`, `Ready to draft`,
`Draft layout`, and `Human reviewed`. These are workflow states, not evidence
verification or award ratings. Do not mark a story reviewed without confirmation.

An entry is ready to draft when its main point is clear, relevant records are
available, consequential factual uncertainties are identified, and there is a
supported basis for its proposed award connection. If information is missing,
route it through [intake](../intake-guide.md) rather than filling gaps with prose.

## First three real-content prototypes

Use real records to develop these before expanding the full document:

| Prototype | Purpose | Current Typst starting point |
|---|---|---|
| Mechanical iteration | Show a problem, alternatives or changes, evidence, and applied learning | `content/mechanical.typ`; comparison and photo components |
| Programming/control story | Explain a real behavior or feedback system, its development, and supported results | `content/programming.typ`; evidence cards and comparison components |
| Team-attribute story | Explain one supported Connect, Reach, or Sustain narrative | `content/outreach.typ` where appropriate; adapt or add content only after story selection |

`content/mechanical.typ` now contains MECH-01, based on the supplied records.
`main.typ` now renders only this selected story as a three-page reader-first draft.
Programming and outreach files remain unused layout prompts, not selected stories.
The trial's physical page 1 is not content page 1 of the final allocation above.
For a Sustain or internal team-development story, select the right source records
rather than treating the outreach prototype as the only source.

A useful narrative pattern is purpose, approach/alternatives, evidence/results,
then learning or the next decision. Adapt it to the story; not every page needs
every element or a numerical metric.

## Typst implementation sequence

1. Add the team's existing ideas to the story register, linking evidence and
   marking gaps. Confirm provisional allocations and supporting award paths
   before treating them as a review baseline.
2. Draft the three representative stories and use them to refine shared styling
   and comparison, diagram, photo, and results layouts in `template.typ`. Plan
   the takeaway, flow, and explanatory visuals before filling pages with prose.
3. Review the rendered prototypes for accurate claims, clear award connections,
   readability, story flow, useful visuals, and fit. Address human-selected
   findings, not unlimited redesigns.
4. Add a dedicated identification cover once the team number, season/event details,
   and approved branding are supplied. Keep award evidence on content pages.
5. Assemble selected stories in `main.typ` in the agreed order. Add content files
   as needed; do not generate 15 empty pages or force one file per page.
6. Allocate reserve space only where stronger evidence warrants it. Update this
   map and the story register when allocations change.
7. Review the concrete edition against the official rules and the agreed scope.
   Page-count and content-fit checks still need implementation; a successful build
   does not establish compliance.

## When planning is ready to advance

The next milestone is a populated story register and three real-content prototypes,
not a polished 15-page submission. Each selected prototype needs a clear main point,
source references, accurate criterion connections, and visible unresolved gaps.

For the first steel-thread trial, the user selected **one mechanical story, PDF
build, and scoped review** on November 23, 2026. Its acceptance scope is a readable
single-page MECH-01 draft with source traceability, honest evidence boundaries,
and one review identifying human actions. The review does not select an MCI/TA
path, approve event submission, require the other two prototypes, or trigger
automatic rewrites. Keep existing typography and margins; no new styling standard
was approved for that trial. After the build, freeze the artifact identity for
that review.

On November 24, 2026, the user requested a separate formatting update using the
supplied team palette, Space Grotesk, and example portfolio. The shared template
now applies that visual direction to the existing MECH-01 narrative, including
team/page badges, blue table headers, and rounded callouts. Sponsor-example colors
are excluded. That formatting-only version remained a one-page preview without a
cover; no source record, evidence status, or prior scoped review result was changed.
The [build instructions](README.md#visual-styling) document the styling draft.

The user then explicitly requested a two-page draft applying the busy-reader
guidance. Its reading sequence is strategy -> compared options -> accepted
tradeoff -> reported component changes -> next validation. The story register
above reflects that prototype allocation, not a change to the final season budget.
The chart uses the recorded matrix totals and all eight weights; the flow diagrams
summarize reported decisions, not unrecorded mechanism geometry. The initial
two-page draft had no approved mechanism photos. The user subsequently supplied
and approved a four-hood photo and explained the print-direction and thickness
changes. Page 2 now uses that photo in place of the conceptual change diagram;
the detailed source account and permission remain in the mechanical record.
All four reportedly still produced backspin. The user then supplied the final
counter-roller photo and clarified its gearing from the flywheel's motor and
twice-speed operation. It appears on the same second page as the alternatives.
The photo supports assembly appearance, not measured backspin elimination.
Intake photos and dated tests remain open needs. Body sizes and margins remain unchanged.
This is a new draft, not a recheck or extension of the earlier one-page review.

The user subsequently clarified that printing upright left horizontal layers
that increased backspin, while printing lying down produced vertical layers
and a slight improvement, not elimination. The mechanical record preserves this
clarification. The user authorized three pages rather than sacrificing layout
quality: both photos remain on page 2, and the other iterations and next steps
move to page 3. This updates the current prototype allocation, not the season
budget or earlier frozen review. Font sizes and margins are unchanged.

The next user-directed layout revision groups the print discovery entirely
under the hood photo: captions are centered beneath the first hood, second
hood, and final pair. A short decision bridge connects persistent backspin to
the powered roller. The final photo and vertically centered explanation share
a panel, with a concise qualitative-result limitation beside the claim.
Internal photo-position cautions remain in the records rather than appearing
as judge-facing commentary; the AI credit stays separate. The three-page
allocation and evidence status are unchanged.

Before a final edition, humans must confirm the page/story allocation, supporting
award paths, layout/readability standards, event instructions, and remaining
actions. Freeze those decisions for the revision cycle. Optional improvements
and unused reserve space do not move the finish line.

This Markdown plan is an internal roadmap. It does not generate Typst pages,
change the PDF automatically, or add a planning page to the submitted portfolio.
