# FTC judging speech and slides

Edit [speech.md](speech.md), then rebuild. It is the editable source for both
the read-aloud speech and the PowerPoint, not a replacement for factual
[team records](../../records/team/README.md). This folder is separate from the
[PDF portfolio](../../portfolio/README.md).

The speech began as an eight-student draft from December 22, 2026;
`speech.md` contains subsequent revisions and added slides. It remains a draft
for human review. The mission/GEAR opening is followed by game strategy,
engineering process, subsystem iterations, and software reuse with adaptable
autonomous. New slides can leave their speaker as `To be assigned` during
drafting; assign the speaker before rehearsal.

The December 26 feedback revision retains ten slides, with Cooper on slides
three, nine, and the closing slide ten. The existing Nextcloud deck's closing
wording and speaker display tags are preserved in Markdown; the tag meanings
remain unspecified. Slide eight uses a compact transfer/turret story; the fuller
account and corrected turret chronology are preserved in the mechanical
records, not repeated across slides seven and eight. The existing 90-word/minute
model estimates 8:42 with handoffs/reserve, two seconds longer than the preceding
ten-slide deck. It remains an over-time draft against the original five-minute target;
the estimate is not a timed rehearsal.

The editable [Q&A study guide](q-and-a.md) holds interview questions, draft
answer points, and study notes. Update it directly as the team practices.
It is separate from `speech.md` and is not included in the speech slides.
Its user-supplied award tags are study labels, not criterion assessments.

## Q&A study PowerPoint

Edit [q-and-a.md](q-and-a.md), then build a separate study deck:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\doc\team\presentations\ftc-judging\build-qa.ps1
```

Each numbered `## Number. Title` section becomes one slide with the full
`Question`, `Draft answer`, and `Memory cue`. `Award tags` appear as study
labels; follow-up examples and `Study note` content are retained in speaker
notes. Keep these fields and use consecutive numbers starting at 1.
Questions, answers, memory cues, and tags must be plain text; wrapped lines
and blank lines between answer paragraphs are supported.

The local builder uses installed desktop PowerPoint, preserves all wording,
and rejects text overflow rather than cutting or shrinking answers.
Add `-CheckOnly` to check the source structure without PowerPoint.
It writes `build\PUNISHERS-team-Q-and-A.pptx` and previews in
`build\qa-slides`, without changing the speech deck.

The student copy is kept beside the speech in
`C:\Users\pawin\Nextcloud\Punishers 30579\Seasons\BIOBUZZ 2026`.
After rebuilding, copy the generated Q&A deck there, preserving any direct
PowerPoint edits before replacing an existing copy. Direct slide edits do not
update Markdown. Generated files remain Git-ignored; keep the editable Markdown
and builder in the repo.

Run the Q&A parser regression checks without PowerPoint:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\doc\team\presentations\ftc-judging\test-build-qa.ps1
```

## Editing

Each `##` heading starts a slide. Change its title, speaker, timing fields, and
plain-text paragraphs under `### Script`. Blank lines separate spoken paragraphs;
ordinary line wrapping within a paragraph does not affect the slides.
Reorder or copy whole slide blocks to change the presentation, updating the slide
numbers and timing plan to match.

```markdown
## Slide title

**Slide:** 1  
**Speaker:** Student first name  
**Estimated delivery:** 0:30  
**Overall range:** 0:00 - 0:30

### Script

Write every word the student should say, including introductions and transitions.
Do not rely on the title to supply spoken words.

### Notes

Internal claim limits and rehearsal guidance; not shown in the read-aloud panel.

### Sources

- [Supporting record](../../records/team/README.md)
```

`Notes` and `Sources` are optional for the builder; retain them with factual
claims. Source links are relative to the Markdown file. Local file targets
are checked for existence; web links are allowed but are not fetched or verified.
The builder understands this small format, not general Markdown slide markup:
use plain prose in Script, not bullets, emphasis, links, or code.
The `Slide`, `Speaker`, `Estimated delivery`, and `Overall range` fields are
required. Use consecutive slide numbers in document order and times in `M:SS`.
Delivery must equal the end minus the start of its range; ranges cannot overlap.
Do not change the field labels or the `Script`, `Notes`, and `Sources` headings.
Material before the first slide is internal document context.

Titles, speakers, handoff cues, and timing labels are not spoken. Notes and
source references are copied into PowerPoint speaker notes. Keep factual
corrections in the linked records, not only in the speech.

Every generated slide has a footer such as
`SLIDE 1/8 | EST. DELIVERY 0:44 | OVERALL 0:00 - 0:44 / 5:00`.
Delivery is the estimated speaking time for that slide alone; the overall
window is its position on the five-minute presentation clock. The builder reads
the slide number, delivery duration, and range directly from **`speech.md`**.
It does not replace them with calculated values or rewrite the file.
Adjust those fields when editing or reordering the speech.
The initial plan leaves three seconds between windows for handoffs; you can
adjust those gaps in the Markdown. The builder reserves another ten seconds
after the final window in the overall planning total, not in slide delivery.

## Build locally

Run from the repository root in PowerShell:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\doc\team\presentations\ftc-judging\build.ps1
```

This uses Windows and installed desktop PowerPoint. No upload or connected
Copilot Microsoft account is involved. `-ExecutionPolicy Bypass` applies only
to that process; it does not change the machine's execution policy.
If organizational policy blocks scripts, follow that policy instead.

To build the current ten-slide wording as an over-time draft, using 26-point
scripts to fit the longer passages without changing the words:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\doc\team\presentations\ftc-judging\build.ps1 -AllowOvertime -ScriptFontSize 26
```

`-AllowOvertime` explicitly warns instead of stopping on the time limit.
It preserves all wording and Markdown timing fields, adds an overtime warning
to speaker notes, and does not waive format, source-link, or text-overflow checks.
The default build still enforces the under-five-minute target.
You can also combine this switch with `-CheckOnly` while editing.
`-ScriptFontSize` sets a consistent script font from 24 to 30 points; the default
is 30. Text is never automatically shrunk or cut to fit. Titles remain 30-point.

Generated files go to the Git-ignored `build` folder beside the source:

- `build\PUNISHERS-team-speech.pptx`: editable, manually advanced slides.
- `build\slides\slide-01.png`, etc.: slide previews.

Close the generated PowerPoint before rebuilding. Rebuilding replaces generated
files; direct PowerPoint edits do not flow back into Markdown.
Commit the Markdown, builder, and documentation, not the generated files.
No chat history, session folder, Node, Python, or additional packages are needed.

## Check wording and timing without PowerPoint

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\doc\team\presentations\ftc-judging\build.ps1 -CheckOnly
```

This validates the format and local source-file links and reports slide numbers,
speakers, word counts, delivery durations, and overall practice windows from
the Markdown.
It does not check layout or verify facts.
An independent reading check uses 90 words/minute by default and warns if the
words are likely to take longer than a slide's stated delivery duration.
Team number 30579 counts as five spoken digits; hyphenated words are split.
Pass `-WordsPerMinute 95`, for example, to check using a rehearsed pace.
This changes the reading check, **not** the timing fields or the slide footers.
Estimates are not timed rehearsals.

An invalid timing plan fails. Unless `-AllowOvertime` is explicitly supplied,
a plan reaching five minutes with the ten-second reserve fails, and a word-based
reading check reaching five minutes also fails.
A plan at or above 4:45 warns about limited margin.
Full builds also reject vertically overflowing text rather than automatically
shrinking the selected script font or silently cutting words. Shorten text,
split a slide, or explicitly select a smaller `-ScriptFontSize` if it overflows.
If a build reports an error, do not assume an existing
PowerPoint reflects the latest Markdown.

Builder regression checks, without PowerPoint:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\doc\team\presentations\ftc-judging\test-build.ps1
```
