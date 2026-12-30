# Night at the Movies flyer

One-page US Letter PDF for email sharing and a color printer.
Full-height red curtains frame a single cinema poster across the entire
8.16-by-10.66-inch artwork area, with a narrow 0.17-inch white border on US Letter.
The key details sit within the light ivory
center; a black/gold projector and filmstrip, stars, popcorn, and a blue
foreground band complete the artwork. There is no separate white lower content area. It is distinct from
the team's pit banner and does not reuse its logo or QR code.

## Artwork

`assets\cinema-poster.png` is original AI-generated decorative artwork adapted
from this flyer's earlier landscape illustration, using the supplied pit
banner as a visual-style reference.
It is not a photograph, event evidence, or a depiction of a film screening.
No event lettering is baked into the image; all event details remain in
the Markdown source and are typeset by Typst.

At the user's December 26 direction, the blue movie-equipment and film-reel
pixels were recolored to shaded black/charcoal. This was a local color edit,
not a regenerated illustration: dimensions, shapes, gold accents, and the
remaining colors were retained. Flyer wording and QR placement are unchanged.
Following further feedback, the bottom foreground band's original blue pixels
were restored from the earlier artwork, keeping the camera and film reels black.

For the Brother MFC-L3780CDW print layout, the original artwork is extended by
11 pixels on the left and 12 on the right, repeating each row's edge colors.
All original pixels are preserved. This matches the printable rectangle without
stretching the illustration or cropping its stars, equipment, or blue footer;
the final aspect-ratio fit crops only a fraction of the added edge pixels.

The artwork is stored locally with the layout, so rebuilding needs no
online account or image-generation service. Preserve its aspect ratio.
Do not substitute movie stills or copyrighted characters.

## Edit the event details

Edit the **Public flyer fields** in the
[fundraiser record](../../records/outreach/fundraising/2027-01-23-night-at-the-movies.md).
This is the factual source of truth. The template reads those fields directly
and rejects missing, duplicate, or empty fields. Use `YYYY-MM-DD` for the date;
the displayed weekday/date is calculated from it.

Keep the poster concise: one beneficiary statement, title, date,
venue/address, expanded schedule, admission/offering, and the
friends invitation. "Learn more here:" and the centered website QR follow,
then the centered performer details.
The red-carpet attire invitation is omitted so everyone feels welcome.
The header names Punishers FTC robotics team #30579 and STEM Alliance; the
scholarship goal remains in the record rather than the printed header.
The performer-name and performer-credit fields control the
three printed entries for four people. Emma and Sylvie share one name/credit
entry; Jane's credit uses FM Symphony Orchestra to fit on one line.
Movie music, robot demos, games, and door prizes appear
in the schedule only; popcorn/candy appear under social time. There is no
separate activities section.
Long invitation/funding messages remain in the record rather than repeating
the poster's highlights. Describe scholarships as a goal, not existing awards.

The current lineup is Jane Capistran, Emma Winje, Sylvie Winje, and Jennifer West.
Cassie Keogh and Dr. Tyler Wottrich are excluded at the user's direction.
Free admission and a voluntary free-will offering replace the old ticket prices.
Both the team and STEM Alliance are beneficiaries, with a goal of creating
scholarships for FTC teams in need. FIRST/FTC awareness remains an event goal,
without a lengthy explanation under social time. Jennifer's printed credit
is Vocalist, NDSU Vocal Performance Graduate.

Keep generous line spacing and visible gaps between performer entries.
Performer names use 13-point text and credits use 9.5-point text, retaining
the existing name/credit and entry gaps.
The "Can't attend?" panel and donation QR are omitted at the user's direction.
The earlier supplied `assets\donation-qr.png` remains linked from the record
as history; it is not used by the current layout.
The different `assets\website-qr.png` links to `https://punishersrobotics.com/`.
`Website QR` is relative to `flyer.typ`; `Website URL` must match its encoding.
Preserve the supplied 656-by-656 pixels and white border. The QR prints at
1.05 inches wide, centered above the performers, with the `Website label`
directly above it. It is clickable in the PDF; keep it clear of the foreground artwork.
No RSVP requirement, tax-deductibility claim, or donation result is invented.
Review event/performer arrangements before distributing the flyer.

## Build

Use Typst **0.15.1**, as documented in the
[portfolio setup guide](../../portfolio/README.md#local-setup-and-preview).
The flyer reuses the repository's bundled Space Grotesk fonts.

From the repository root:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\doc\team\presentations\night-at-the-movies\build.ps1 -TypstPath 'C:\path\to\typst.exe'
```

Output: `build\Night-at-the-Movies.pdf` next to this README.
Generated files are ignored by Git; the Markdown, artwork, layout, and builder are
the editable repository sources. This does not rebuild or change the portfolio.

For a visual preview, using the same executable path:

```powershell
& 'C:\path\to\typst.exe' compile --root . --ignore-system-fonts --font-path doc\team\portfolio\fonts --format png --ppi 144 doc\team\presentations\night-at-the-movies\flyer.typ 'doc\team\presentations\night-at-the-movies\build\flyer-{p}-of-{t}.png'
```

Check that the result is one page and no text overlaps or escapes the frame.
Print on US Letter paper at **Actual size / 100%**, with two-sided printing off.
The current layout is for the user's **Brother MFC-L3780CDW**, which does not
support borderless printing. Its
[model-specific unprintable-area table](https://support.brother.co.jp/j/s/support/html/mfcl3780cdw_jpn/doc/html/GUID-904143DE-6F48-47B6-BA9A-182AB92F2194_1.html)
lists 4.2 mm on all four sides for Letter printing. The table values were
retrieved through indexed web search; direct access to the manual page was blocked.
The design uses **0.17 inches (4.32 mm)** on each side, just inside that limit.
The full artwork fits inside this border; text and the QR retain their interior
placement. Do not select borderless printing or add another margin.
Use the Brother driver, US Letter paper, and **Actual size / 100%**; disable
automatic fit/shrink scaling. Check the printer preview before printing.
If desired, trim only the white border along the artwork's rectangular edge;
do not cut into the illustration. This produces a slightly smaller flyer.
Actual paper output has not been verified; application and driver settings can
affect the printable area.
Printer color/ink results depend on the selected printer and paper.
