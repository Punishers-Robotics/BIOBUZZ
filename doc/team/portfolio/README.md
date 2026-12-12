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

`main.typ` currently assembles a **six-page working preview**, without a cover:

| Preview physical page | Content |
|---|---|
| 1 | Recruitment, then Mentoring (OUT-01 and OUT-02) |
| 2 | STEM awareness (OUT-03) |
| 3 | Community, then Fundraising (OUT-04 and OUT-05) |
| 4-6 | MECH-01: MVP choice, hood/counter-roller discovery, then other component iterations |

The new outreach draft uses the existing three-page allocation for eventual
content pages 2-4; it does not add five separate pages or consume the separate
sustainability allocation. The latest formatting pass also removes reader-facing
documentation tasks from the mechanical copy without changing its reported
results. Planned final page
numbers are not these preview page numbers.
Source records are linked in the [story register](page-plan.md#turn-ideas-into-stories)
and identified in Typst source comments. Outcomes are team-reported, not verified.
`content/outreach.typ` now contains real-content drafts with visible photo
reservations. `content/programming.typ` remains an unused sample prompt.
`template.typ` owns typography, colors, identification, captions, evidence cards,
and comparison layouts. These are lightweight Typst files, **not Markdown**;
Markdown conversion is not part of this prototype.

The outreach and mechanical stories are drafts, not approved publishing copy.
The remaining programming sample is a writing prompt, not team accomplishments.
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
