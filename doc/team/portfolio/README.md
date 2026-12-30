# BIOBUZZ portfolio prototype

This is the starting point for a repo-first, student-owned FTC portfolio:
students edit curated content, shared Typst layouts keep formatting consistent,
and GitHub Actions builds a PDF for review. No Typst account or subscription is
required. The robot's Gradle build is unchanged.

Start with the Markdown [team records](../README.md#where-does-my-documentation-go)
to document current details and dated evidence. This folder contains the shorter
publishing version, not the team's working notebook.

The [requirements area](../requirements/README.md) holds the 2026-2027 BIOBUZZ
criteria and confirmed Inspire/Think priorities separately from team records.
Follow the [editorial guide](editorial-guide.md) to use award language explicitly
and connect each narrative to supporting records.

The [starting page plan](page-plan.md) records the provisional cover/content budget,
an evidence-linked story register, and the Typst implementation sequence.
It is an internal roadmap, not a final allocation or an automatically rendered page.

The [review guide](review-guide.md) and [report template](review-report-template.md)
provide a separate, human-directed review process. It reports stable criterion
coverage, evidence gaps, and concrete actions without automatic rewrites or an
award score. No review or approval of the placeholder pages has been performed.

## Student quick start: chat, check, preview

Students do not need to edit Typst. In a repository-connected chat:

1. Say **"Record this update about our intake..."** and describe the work naturally.
   Review the proposed Markdown changes and resolve consequential questions.
2. Separately say **"Plan the takeaway, story flow, and explanatory photos or
   diagrams for MECH-01 from those records. Identify available sources and
   missing assets; don't edit publishing content yet."** Choose the approach
   before requesting layout changes.
3. Then say **"Update MECH-01 using the selected story and visual plan, and build
   the preview. Follow the generation rules; keep evidence gaps and follow-up
   requests outside the portfolio."**
4. Open `build\portfolio.pdf` or download the **Portfolio PDF** Actions artifact
   after the publishing-source changes are pushed. Check both the page and its facts.
5. Say **"Review MECH-01 once using the review guide, including story flow and
   visual explanations; report actions, don't edit."**
   Choose which findings to address before asking for a focused recheck.

These are requests to an agent, not special commands or an unattended service.
Record intake alone never changes publishing copy. A reviewer does not rewrite it.
No student-usability trial has been conducted yet.

The [busy-reader standard](editorial-guide.md#design-for-a-busy-reader) guides
planning, drafting, and review: a strong story, clear flow, and useful pictures
and diagrams should make the portfolio easy to consume. This is not an automatic
content-quality check. Missing photos or technical evidence still need human
input; guidance changes alone do not automatically revise the PDF.
Apply the [generation rules](editorial-guide.md#apply-these-rules-on-every-generation)
on every build shared with readers: no visible team TODOs, bookkeeping-status
blocks, report-completeness commentary, or asset requests;
unnumbered topic/subsection headings and supporting points, raised titles,
balanced approved margins, and the approved
orange team/page banner. Further orange placements need human direction.

## What is ready

`main.typ` currently assembles a **thirteen-page working preview**, without a cover:

| Preview physical page | Content |
|---|---|
| 1 | TEAM-01: Meet the PUNISHERS—mission, GEAR principles, coach/mentor-led ESP, and defined responsibilities |
| 2 | Recruitment and mentoring; April/June Capstone visits |
| 3 | STEM knowledge sharing: Learning Days presentations and the media note |
| 4 | Nativity, ND Homeschool conference, Washington, DC/Hoeven's staff with the supplied visit photo, Sanford community service, and WDAY at BIOBUZZ recruiting night |
| 5 | Honey fundraising and funding snapshot; one fundraising-outreach table for Bobcat, Kiwanis, Jet Center, and FM Engineering, with event photos |
| 6 | STRAT-01: Finding our MVP (pollen)—weighted decision matrix, reveal-day question, V1/V2 progression, adaptable autonomous, and match priorities |
| 7 | ENG-01: Our Engineering Process—system design and the supplied V-model, Steel Thread/MVP/incremental value, and the strategy-led Ri3D/V1/V2 iteration plan |
| 8-9 | MECH-01: hood/counter-roller discovery, then other component iterations |
| 10 | PROG-01: turret aiming, distance-based flywheel speed, readiness indication, and shared code across match configurations |
| 11 | PROG-02: Pinpoint/Pedro Pathing aiming inputs and last season's shooting-to-Desmos calibration process, reused as an approach this season |
| 12 | PROG-03: Flexible autonomous recipes, planned no-code setup selections, pickup adjustments, and named field positions |
| 13 | TEAM-02: AI-assisted code reuse, student-provided factual records, reusable communications, and professional technical skills |

The third software page, **Autonomous as a recipe**, follows page 11 and keeps
the AI workflow as the closing page. Solo, alliance, and leave & park only
are the proposed routine choices. Color, start, and final park are intended
pre-run selections without code edits; easy pickup-location adjustment is
a separate requirement. The named-position approach is user-reported, and
the workflow graphic is conceptual rather than a verified setup interface.
See the [programming source account](../records/programming/README.md#flexible-autonomous-recipes).

The December 24 closing page, **Our ideas. AI support.**, explains the team's
reported use of GitHub Copilot and VS Code with GPT-based models. A conceptual
workflow diagram connects student content, repository records, AI-assisted
drafts, and possible communication formats. Portfolio, speech, and Q&A are
existing source examples; grant writing and engagement write-ups are
possibilities, not claimed completed submissions. Modular code, centralized
sources, and Git version control are concrete professional-practice examples,
not a certification or measured skill/time-saving result.
See the [team workflow record](../records/team/ai-assisted-workflow.md).

The December 21 engineering-process page, **Our Engineering Process**, sits directly
after the MVP strategy page. The user-selected V-model picture pairs requirements,
system, subsystem, and module design with acceptance, system, integration, and
unit testing around the build phase. Three capability stages explain Steel
Thread, MVP, and incremental value; a team-specific table connects Ri3D, V1,
and V2 scope to the game strategy. The diagram and test prompts explain the
intended process, not proof of completed validation. Generic lift, house, and
Version 1-5 examples are not adopted as team history, and V2 completion is not
claimed. The supplied picture replaces the initial recreated diagram; only
the white diagram panel is cropped into record and publishing assets, preserving
its labels and colors without the surrounding notes. The original source and
creator remain unrecorded.
See the [draft process record](../records/strategy/engineering-process.md) and
[ENG-01 planning entry](page-plan.md#engineering-process-story-december-21-2026).

The December 20 consolidation, **Finding our MVP (pollen)**, combines the
former game-strategy and first-MVP design pages into one page. The full eight-row
decision matrix shows criterion weights, all three options' ratings, and weighted
totals of 907, 842, and 794. Its tradeoff favors simplicity and MVP readiness over
the highest performance rating. The September MVP choice remains distinct from
the later season strategy decision. The page also preserves the reported progression:
questioning nectar/flower scoring at the first meeting on reveal day, building
V1 with options open, then committing V2 to pollen and hive tips in both
autonomous and TeleOp. V2 completion or performance is not claimed.
The closing section connects modular autonomous adjustments to learning from
Exodus at MTI, where the team reports partnering with and watching them.
It identifies Exodus as last season's FIRST Championships world champion and
MTI winner per the user's clarification, not independently checked results.
This remains brief prior-season context, not a detailed DECODE case study.
The decision is informed by the user-supplied RoboCodex video.
Collecting pollen from flowers remains allowed;
nectar and flower scoring are not objectives. Qualification ranking points
and finals scoring are distinct priorities. The detailed Auto Excellence
routine, unverified numerical ranking rules, and invented research charts are
excluded. The matrix replaces the discussion photo and separate totals chart
to prioritize visible decision evidence on the single page; the approved photo
remains available in assets without an assigned decision date.
The video title/channel and public description
were checked, not the full video/transcript or underlying dataset. See the
[strategy record](../records/strategy/game-strategy.md) and
[STRAT-01 planning entry](page-plan.md#game-strategy-story-december-20-2026).

The opening content page was selected December 17 and retitled **Meet the
PUNISHERS** December 18, 2026. A transition after the mission introduces GEAR
as the principles defining how we work toward that mission together. Its photo
reservation is a neutral `PHOTO` box; individual assignments are omitted.
The mission uses the corrected "We strive" wording and remains aspirational.
A centered blue SVG gear sits closely below the mission/photo row between
unboxed principles: G = Growth Mindset and
E = Excellence on the left, A = Accountability and R = Reach out on the right. The learning
narrative introduces the reported many-new-members season, followed by
blue Explain/Show/Practice chevrons, each with a centered title and explanation,
for building confidence before handing over
responsibilities. Working together uses a short captain introduction above two
side-by-side tables for crew responsibilities and competition roles, with shared
blue headers and alternating row fills rather than repeated cards.
The captain introduction reflects the December 18 clarification: technical lead
across mechanical and programming, future competition spokesperson, and
collaboration with coaches and mentors toward shared team goals.
GEAR and crew summaries
describe team expectations and defined duties, not independently verified
outcomes. The gear illustration is locally authored explanatory artwork,
not a new team logo. The page uses the shared header and plain, unnumbered
headings, without adopting the experimental glove markers.

The outreach draft now uses four pages (physical pages 2-5), following the user's
December 18 request for more pictures and permission to use a fourth page when
useful. This takes one provisional reserve page, not the separate sustainability
allocation. Seven new publishing photos match the approved record copies:
Kidfest and both Capstone visits on page 2, Nativity on page 4, and Bobcat,
February Kiwanis, and Jet Center on page 5. Existing photos remain, with larger
Learning Days panels on page 3. The December 18 expansion retains nine additional
2026 events. At the user's direction, Jet Center, February Kiwanis, and
FM Engineering share Bobcat's fundraising-outreach table on page 5, not page 2.
Capstone's April discussion and June 3 presentation
are separate activities grouped under Recruitment before Mentoring.
The user explicitly confirmed that no team was started; the page describes
an effort to encourage formation, not successful recruitment.
The June presentation's about-15-person audience is reported, not a new-team outcome.
Washington, DC/Hoeven's staff is
in STEM awareness, retaining its broader funding request without claiming an
award or receipt. Bobcat funding is reported without assigning the snapshot's
amount to that presentation. The latest formatting pass also removes reader-facing
documentation tasks from the mechanical copy without changing its reported
results. Planned final page
numbers are not these preview page numbers.
Source records are linked in the [story register](page-plan.md#turn-ideas-into-stories)
and identified in Typst source comments. Outcomes are team-reported, not verified.
`content/outreach.typ` now contains four real-content drafts with selected photos
and no photo reservations. Source and permission details are in the
[record photo register](../records/assets/README.md#outreach-photos-supplied-december-18-2026).
`content/programming.typ` now contains the first PROG-01 draft:
**Let the driver focus on the game**, under the page title **Aim. Adjust. Signal.**:
auto-aiming turret, distance-based flywheel speed adjustment, and the function
of a ready-to-shoot light. Prior-season use and current integration status
remain in records, not rollout commentary on the page. A conceptual schematic
and a converging software-flow diagram explain the reported common implementation across
TeleOp/Auto, Red/Blue, starting positions, and autonomous routines.
Controller and route icons represent driver and autonomous requests feeding one
shared implementation that controls the robot. This replaces the hardware-link
trial; the arrows represent software flow, not wireless communication. Both
graphics are conceptual, not hardware-wiring diagrams. The separate closing
paragraph explains the maintain-once benefit across all match combinations.
The page explains the reported approach
without inventing readiness conditions, current integration, or measured
performance gains; see the [story direction](page-plan.md#programming-story-direction-december-18-2026).
PROG-02, **Turn shots into targets**, connects Pinpoint odometry and Pedro
Pathing's estimated position/heading with known goal coordinates and the team's
stationary aiming calculations. The calibration narrative follows the user's
reported process: hundreds of shots, repeatable distance/velocity pairs, then
a curve fitted in Desmos to derive an equation for code. After an explicit
clarification, the page labels that testing as last season's work and explains
that this season reuses the approach, not established historical coefficients.
Its geometry schematic uses illustrative positions, not an official BIOBUZZ
field layout. No current-season shot-data graph, fitted coefficients, completed
trial comparisons, or moving-shot compensation are presented. Moving-shot
tuning remains reserved for the last software page, which is not yet generated.
`template.typ` owns typography, colors, identification, captions, evidence cards,
and comparison layouts. These are lightweight Typst files, **not Markdown**;
Markdown conversion is not part of this prototype.

The team, outreach, mechanical, and programming stories are drafts, not approved
publishing copy. The programming draft is an approach-level introduction, not
a verified sensor/control implementation or reliability result. The second
programming page explains localization inputs and the reported historical
calibration process, not measured current-season calibration outcomes.
The shared styling now uses the supplied team branding and portfolio example;
see [Visual styling](#visual-styling). The layout and page plan remain drafts.
US Letter is
a permitted page size under the referenced BIOBUZZ rules, but this prototype is
not an event-ready submission. Add a dedicated identification cover, approved
logo, photos, and actual evidence, and review all
[submission requirements](../requirements/biobuzz-2026-2027/portfolio-rules.md)
before preparing an event edition.

## Local setup and preview

Download the **0.15.1** compiler for your platform from the
[official Typst release](https://github.com/typst/typst/releases/tag/v0.15.1).
Extract it and add the folder containing `typst.exe` to your PATH on Windows,
or invoke the executable by its full path. No global installer is required.
Confirm `typst --version` reports `0.15.1`, matching CI.

From the repository root, run this PowerShell command (also used by CI):

```powershell
.\doc\team\portfolio\build.ps1
```

For an extracted compiler not on PATH, pass its actual executable path:
`.\doc\team\portfolio\build.ps1 -TypstPath 'C:\tools\typst\typst.exe'`.
The helper checks the pinned version, creates the build folder, and surfaces
compilation errors. Paths resolve from the script's location, not the caller's.
PowerShell must permit running this repository script under your device policy;
the direct compiler commands below are an alternative without changing that policy.

Direct compilation:

```powershell
New-Item -ItemType Directory -Force doc\team\portfolio\build | Out-Null
typst compile --root doc\team\portfolio --ignore-system-fonts --font-path doc\team\portfolio\fonts doc\team\portfolio\main.typ doc\team\portfolio\build\portfolio.pdf
```

Open `doc\team\portfolio\build\portfolio.pdf` in your PDF viewer. For continuous
rebuilds while editing, run:

```powershell
typst watch --root doc\team\portfolio --ignore-system-fonts --font-path doc\team\portfolio\fonts doc\team\portfolio\main.typ doc\team\portfolio\build\portfolio.pdf
```

Stop the watcher with Ctrl+C. The template uses the bundled Space Grotesk
fonts; ignoring system fonts keeps local and CI layout consistent. It has no
external Typst packages. Generated files under `build` are ignored by Git.

## Visual styling

The formatting draft takes visual direction from the supplied
**BioBuzz Portfolio 2026.pdf**, without copying its page allocations or treating
its content as verified records. The December 12 header uses the separately
supplied orange team/page example:

| Element | Shared setting |
|---|---|
| Primary color | Punisher Blue `#003683` |
| Accent color | Light Blue `#0075C0` |
| Orange colors | Highlight `#ffbd59` behind the team/page banner; text `#ff9900` reserved for future human-selected use |
| Supporting colors | Pale blue panels, dark body text, white backgrounds |
| Margins | Left/right 0.25 inch, shared by body/header/footer; body top 0.90 inch, bottom 0.70 inch |
| Font | Space Grotesk, regular and bold |
| Type sizes | Title 28 pt; section 16 pt; subheading 12 pt; body 11 pt; captions, identification, and footer 10 pt |
| Identification | Rounded orange banner at upper right: `PUNISHERS #30579 \| 4`, with the actual page number and black text; season in footer |
| Navigation | Title top-aligned with the banner in a shared two-column header, with no extra heading space. Banner-to-award gap 7 pt; visible header-to-body clearance at least 12 pt. No Subject badge |
| Subtopics and supporting points | Descriptive, unnumbered headings/points; retain page/team numbers and factual numbers |
| Components | Blue table headers, alternating row fills, rounded callouts, three-step flow diagrams, comparison columns, and captioned image panels |

The logo-bullet treatment is a separate experiment, not a shared-template
default or an approved rule. The current comparison uses
`build\portfolio.pdf` for plain, unnumbered headings and
`build\portfolio-logo-bullets-preview.pdf` for a gloves-only marker beside topic
headings. The reusable transparent PNG,
`assets\punishers-boxing-gloves.png`, is extracted from the original embedded
artwork in the supplied `punishers-final.svg`: the gloves and laces retain their
original shape and colors, without the lettering, team number, or circular rings.
The experimental wrapper uses the same marker size for every topic: the larger
Community/Fundraising example selected by the team. The **glove bodies**, rather
than the whole image, match the measured height of `Community` at the shared
16-point heading size. Top-align the glove bodies with the subtitle letters;
the strings extend above the text. Do not resize markers based on whether a
particular subtitle contains descenders. The image retains its aspect ratio.
The original supplied logo is unchanged. The reusable PNG and opt-in
[`experiments\glove-markers.typ`](experiments/glove-markers.typ) entry point are
saved in Git so the team can resume the experiment later. It is not imported by
`main.typ` and is not an adopted formatting rule. Original-logo working copies,
PDFs, and rendered previews remain under ignored `build`.

To rebuild the saved experiment, use the same pinned compiler and fonts as the
normal build, substituting the compiler's full path if it is not on PATH:

```powershell
typst compile --root doc\team\portfolio --ignore-system-fonts --font-path doc\team\portfolio\fonts doc\team\portfolio\experiments\glove-markers.typ doc\team\portfolio\build\portfolio-logo-bullets-preview.pdf
```

Create `build` first on a fresh checkout, as shown in the normal build instructions.

The outreach draft also uses shared `photo-story` rows: a visual on the left
with a top-aligned, left-aligned narrative on the right and a 16-point gutter. Shared
`photo-reserve` blocks show pale-blue bordered boxes labeled only `PHOTO`,
without visible asset requests or missing-item notes;
the intended image and permissions stay in the page plan or source comments.
Two parallel teaching examples use matching panels on the STEM-awareness page.
Reserved space is not event evidence.
Selected photos supplied December 12 now replace the FLL, Localization 101,
3D-printing, and Sanford placeholders. The funding image is explicitly captioned as separate
American Crystal Sugar support, not a Kiwanis event photo. The
[record asset register](../records/assets/README.md)
links all sixteen supplied photos and their provenance; five selected copies are
used here. The undated strategy-discussion photo remains linked from strategy
records, not attributed to the MVP matrix or added as a new portfolio story.
Only Kidfest retains a neutral photo placeholder. Shared `photo-panel` blocks
preserve image aspect ratio within the available width and maximum height,
without cropping or invisible letterbox padding. Images align to the column's
leading edge, and 10-point captions center within the actual image width,
6 points beneath it. Above/below prose shares the image's leading edge;
parallel panels and adjacent narratives align at the top.
When approved pictures arrive, replace the reservations with contained photos
and short captions centered beneath them; confirm crop, permissions, and fit
in the rendered PDF. Keep consequential evidence limits close to the claim,
while internal provenance stays in records and source comments.
See the [outreach allocation](page-plan.md#outreach-draft-allocation-december-12-2026)
for the page-by-page visual plan and award-evidence boundaries.
Fundraising uses side-by-side tables for the dated accounting snapshot's income
categories and the organization donations included in that income. Additional
American Crystal Sugar support is identified in its photo caption, not added
to the snapshot total. Posting/reconciliation status and incomplete honey
accounting stay in records and the page plan, not PDF disclaimer blocks.
Do not add a breakdown to its parent total.

Sponsor-example colors are not used. The pale panel tint is a layout choice,
not an additional supplied brand color. This is a styling draft for human
feedback, not an exact reproduction of the example or an event-approved design.
The mechanical records preserve the supplied explanations and their source
status. The three-page mechanical draft now
uses a zero-baseline chart of the recorded decision totals, a goal/choice flow,
and approved photos of four hood iterations and the final counter-roller design
on the same second page, with left-to-right explanations of the alternatives.
The print-discovery account stays in captions centered beneath each relevant
hood or pair. A decision bridge leads to the final photo, with its mechanism
explanation top-aligned alongside it in a shared panel with a 16-point gutter.
It retains all five reported component examples and all eight decision weights.
The chart and goal/choice flow are native Typst vectors, not drawings of
unrecorded mechanism geometry. The hood photo and print-direction/thickness
history are linked from the [mechanical record](../records/mechanical/README.md#hood-iterations-print-direction-and-thickness).
Its layout crops background above/below the parts, keeping all four hoods visible;
the record original and publishing copy retain the full image.
The final-design photo is linked from the
[shared-motor counter-roller record](../records/mechanical/README.md#final-hood-design-shared-motor-counter-roller)
and shown uncropped beside the reported shared-motor, twice-speed explanation
and qualitative result. The hood explanation explicitly distinguishes printing
upright (horizontal layers, more backspin) from printing lying down (vertical
layers, slightly less backspin, but not elimination).
The four other component summaries now have a separate third page rather than
being compressed beneath the photos.
Intake photos are still needed; no images are invented or
pulled from the example portfolio. Text sizes are unchanged; heading spacing
is more compact. The latest December 12 generation rules set shared side margins
to 0.25 inch, with a 0.90-inch body top margin for header clearance,
a 0.70-inch bottom margin, and consistent 16-point photo/text gutters.
This draft has not received a new formal review or human approval.
Team narratives use a consistent first-person voice, including evidence
limitations. Changing voice does not change the reported status of source claims.
The mechanical pages have no Subject badge; the separate
`Award connection: Think` beneath the team/page banner identifies the supported narrative connection,
not an award assessment. See the [editorial guidance](editorial-guide.md#keep-the-teams-voice-consistent).
No automatic detail-level selector or Markdown-to-PDF conversion is added.
Do not delete content or shrink text to hold the earlier one-page trial layout.

The unmodified regular/bold font files in `fonts` come from
[Space Grotesk upstream revision `03507d0`](https://github.com/floriankarsten/space-grotesk/tree/03507d024a01282884232081fc6011c09ff4e849/fonts/ttf/static).
They are redistributed under the bundled [SIL Open Font License](fonts/OFL.txt).
Both the local helper and CI use these same files; no system-font installation
or runtime font download is needed.

## Student contribution flow

1. Use the chat-first steps above, or edit publishing content directly on a branch.
2. Link source records and preserve reported/verified distinctions; never invent
   dates, measurements, or evidence to make a page look complete.
3. Open a pull request targeting the team's documentation branch while this
   prototype is being developed (`documentationWorkflow`), or the approved branch
   once the team adopts it.
4. In the **Portfolio PDF** Actions run, download the `portfolio-<commit>` artifact,
   unzip it, and review the PDF alongside the source changes.
5. Have a student or mentor review wording, evidence, photo permissions, and
   printed readability before merging.

The workflow runs for portfolio changes on pull requests and branch pushes,
and can be started manually from GitHub's Actions tab once it is present on the
repository's default branch. Actions must be enabled in the repository.
Artifacts last 30 days; they are previews, not permanent competition submissions.
For an event, preserve the approved source commit and attach the approved PDF
to a GitHub Release manually.

## Content and layout edits

Use `==` for section headings, `===` for subheadings, and `*text*` for emphasis.
Keep file imports and component calls intact. Edit prose inside square brackets;
shared components apply styling automatically.

To add a photo, create `doc\team\portfolio\assets`, put the approved image there,
and change a content file's photo call to:

```typst
#photo-panel(source: "/assets/mechanism.jpg")[
  Actual revision, test date, and factual explanation of what the photo shows.
]
```

Paths in Typst source use forward slashes. Use `/assets/...` for this component:
the leading slash resolves from the portfolio root supplied with `--root`, not
your computer's filesystem root. Images are contained within the panel rather
than cropped. Keep the original evidence and its permission information in the
Markdown [records](../README.md#where-does-my-documentation-go) and
[record assets](../records/assets/README.md). Copy only approved publishing images
into this portfolio's assets folder and link back to the source record from the
relevant content file. Curate and shorten the evidence rather than duplicating
the entire season notebook. Markdown changes do not automatically update the PDF.

Layout owners edit `template.typ` and select or extend the shared page types.
Do not quietly shrink text or margins to accommodate more content.

## What comes next

This is a visual prototype, **not an award compliance or publishing gate**.
Content can flow onto extra pages; successful compilation does not prove a topic
fits on one page. No overflow is intentionally clipped, but the PDF must be
reviewed for layout problems. There is no fit report, page-limit enforcement,
rubric scoring, AI rewrite trigger, or automatic publication yet.

Next, use the referenced season's official rules and award criteria to establish
the page plan, evidence requirements, readability standards, and measured
content-fit checks. AI may then propose bounded revisions to over-budget content,
preserving facts and leaving layout changes and final approval to humans.
