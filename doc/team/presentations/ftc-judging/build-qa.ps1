[CmdletBinding()]
param(
    [string]$Source,
    [switch]$CheckOnly
)

$ErrorActionPreference = 'Stop'
if (-not $PSBoundParameters.ContainsKey('Source')) {
    $Source = Join-Path $PSScriptRoot 'q-and-a.md'
}
$Source = (Resolve-Path -LiteralPath $Source).Path
$text = Get-Content -LiteralPath $Source -Raw -Encoding UTF8
$sections = [regex]::Matches($text, '(?ms)^## ([1-9]\d*)\. ([^\r\n]+)\r?\n(.*?)(?=^## |\z)')
if ($sections.Count -eq 0) { throw 'No numbered Q&A sections found.' }
if ([regex]::Matches($text, '(?m)^## ').Count -ne $sections.Count) {
    throw 'Each Q&A heading must use ## Number. Title.'
}
$slides = @(
    foreach ($section in $sections) {
        $number = [int]$section.Groups[1].Value
        $fields = @{}
        foreach ($field in [regex]::Matches($section.Groups[3].Value,
            '(?ms)^\*\*([^*\r\n]+):\*\*[ \t]*(.*?)(?=^\*\*[^*\r\n]+:\*\*|\z)')) {
            $label = $field.Groups[1].Value
            if ($fields.ContainsKey($label)) { throw "Duplicate $label in question $number." }
            $fields[$label] = $field.Groups[2].Value.Trim()
        }
        foreach ($label in @('Question', 'Draft answer', 'Memory cue', 'Award tags', 'Study note')) {
            if (-not $fields[$label]) { throw "Missing $label in question $number." }
        }
        foreach ($label in @('Question', 'Draft answer', 'Memory cue', 'Award tags')) {
            if ($fields[$label] -match '(?m)^\s*(?:[-*+] |\d+\. |```)|\*\*|__|`|\[[^\]]+\]\(') {
                throw "$label must be plain text in question $number."
            }
        }
        $paragraphs = @([regex]::Split($fields['Draft answer'], '\r?\n\s*\r?\n') |
            ForEach-Object { ($_ -replace '\s+', ' ').Trim() })
        [pscustomobject]@{
            Number = $number
            Title = $section.Groups[2].Value.Trim()
            Question = ($fields.Question -replace '\s+', ' ').Trim()
            Answer = $paragraphs -join "`r"
            Cue = ($fields['Memory cue'] -replace '\s+', ' ').Trim()
            Tags = ($fields['Award tags'] -replace '\s+', ' ').Trim()
            Notes = $section.Value.Trim()
        }
    }
)
for ($index = 0; $index -lt $slides.Count; $index++) {
    if ($slides[$index].Number -ne $index + 1) {
        throw 'Q&A numbers must be consecutive, starting at 1.'
    }
}
if ($CheckOnly) { return $slides }

function Get-Color([string]$hex) {
    [int]::Parse($hex.Substring(0, 2), 'HexNumber') +
        256 * [int]::Parse($hex.Substring(2, 2), 'HexNumber') +
        65536 * [int]::Parse($hex.Substring(4, 2), 'HexNumber')
}

function Add-Panel($slide, $x, $y, $width, $height, $color) {
    $shape = $slide.Shapes.AddShape(1, $x, $y, $width, $height)
    $shape.Fill.Solid()
    $shape.Fill.ForeColor.RGB = $color
    $shape.Line.Visible = 0
}

function Add-Text($slide, [string]$name, [string]$value, $x, $y, $width,
    $height, $size, $color, [bool]$bold = $false) {
    $shape = $slide.Shapes.AddTextbox(1, $x, $y, $width, $height)
    $shape.Name = $name
    $shape.TextFrame.AutoSize = 0
    $shape.TextFrame.MarginLeft = 0
    $shape.TextFrame.MarginRight = 0
    $shape.TextFrame.MarginTop = 0
    $shape.TextFrame.MarginBottom = 0
    $shape.TextFrame.WordWrap = -1
    $range = $shape.TextFrame.TextRange
    $range.Text = $value
    $range.Font.Name = 'Arial'
    $range.Font.Size = $size
    $range.Font.Color.RGB = $color
    $range.Font.Bold = $(if ($bold) { -1 } else { 0 })
    $range.ParagraphFormat.Alignment = 1
    $range.ParagraphFormat.Bullet.Visible = 0
    $range.ParagraphFormat.SpaceBefore = 0
    $range.ParagraphFormat.SpaceAfter = 6
    $shape.Width = $width
    $shape.Height = $height
    if ($range.BoundHeight -gt $height + 1) {
        throw "Text overflow in '$name' on slide $($slide.SlideIndex): needs $($range.BoundHeight) points; available $height. Adjust the layout or source; no text was cut."
    }
}

$navy = Get-Color '003683'
$pale = Get-Color 'EDF5FC'
$orange = Get-Color 'FFBD59'
$ink = Get-Color '171C24'
$muted = Get-Color '4C596B'
$output = Join-Path $PSScriptRoot 'build'
$previews = Join-Path $output 'qa-slides'
$presentation = Join-Path $output 'PUNISHERS-team-Q-and-A.pptx'
$staging = Join-Path $output ('.qa-staging-' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $staging -Force | Out-Null
$stagedPresentation = Join-Path $staging 'PUNISHERS-team-Q-and-A.pptx'
$app = $null
$deck = $null
$initialPresentations = 0
try {
    try {
        $app = New-Object -ComObject PowerPoint.Application
        $initialPresentations = $app.Presentations.Count
        $deck = $app.Presentations.Add(0)
        $deck.PageSetup.SlideWidth = 960
        $deck.PageSetup.SlideHeight = 540
        foreach ($item in $slides) {
            $slide = $deck.Slides.Add($item.Number, 12)
            $slide.Name = 'Question-{0:00}' -f $item.Number
            $slide.FollowMasterBackground = 0
            $slide.Background.Fill.Solid()
            $slide.Background.Fill.ForeColor.RGB = Get-Color 'FFFFFF'
            $slide.SlideShowTransition.AdvanceOnClick = -1
            $slide.SlideShowTransition.AdvanceOnTime = 0
            Add-Panel $slide 0 0 960 9 $navy
            Add-Text $slide 'Team' 'THE PUNISHERS  |  FTC 30579' 48 24 650 24 15 $navy $true
            Add-Panel $slide 774 22 138 32 $orange
            Add-Text $slide 'Number' ("Q&A {0}/{1}" -f $item.Number, $slides.Count) 785 26 118 25 18 $ink $true
            Add-Text $slide 'Title' $item.Title 48 61 864 36 28 $navy $true
            Add-Text $slide 'Question' $item.Question 48 108 864 72 20 $navy $true
            Add-Panel $slide 48 190 864 276 $pale
            Add-Text $slide 'Answer' $item.Answer 66 202 828 252 24 $ink
            Add-Text $slide 'Memory cue' ('REMEMBER: ' + $item.Cue) 48 479 864 39 18 $navy $true
            Add-Text $slide 'Study tags' ('Study tags (not an assessment): ' + $item.Tags) 48 520 864 17 10 $muted
            $notes = @(
                'STUDENT STUDY DRAFT. Practice in your own words.'
                'Award tags are user-supplied study labels, not an assessment.'
                "SOURCE: $Source"
                'Question, answer, and memory cue are displayed without rewriting.'
                'Follow-up examples and claim boundaries from the Markdown follow:'
                ''
                $item.Notes
            ) -join "`r`n"
            $slide.NotesPage.Shapes.Placeholders.Item(2).TextFrame.TextRange.Text = $notes
        }
        $deck.SaveAs($stagedPresentation, 24)
        foreach ($item in $slides) {
            $deck.Slides.Item($item.Number).Export(
                (Join-Path $staging ('question-{0:00}.png' -f $item.Number)), 'PNG', 1600, 900)
        }
    } finally {
        if ($deck) {
            $deck.Saved = -1
            $deck.Close()
            [void][Runtime.InteropServices.Marshal]::ReleaseComObject($deck)
        }
        if ($app) {
            if ($initialPresentations -eq 0 -and $app.Presentations.Count -eq 0) { $app.Quit() }
            [void][Runtime.InteropServices.Marshal]::ReleaseComObject($app)
        }
    }
    if (Test-Path -LiteralPath $presentation) {
        [IO.File]::Replace($stagedPresentation, $presentation, [NullString]::Value)
    } else {
        [IO.File]::Move($stagedPresentation, $presentation)
    }
    New-Item -ItemType Directory -Path $previews -Force | Out-Null
    Get-ChildItem -LiteralPath $previews -File | Where-Object {
        $_.Name -match '^question-\d+\.png$'
    } | ForEach-Object { Remove-Item -LiteralPath $_.FullName }
    Get-ChildItem -LiteralPath $staging -Filter '*.png' -File | ForEach-Object {
        Move-Item -LiteralPath $_.FullName -Destination $previews
    }
    Write-Host "Built $($slides.Count) Q&A slides: $presentation"
    Write-Host "Previews: $previews"
} finally {
    Remove-Item -LiteralPath $staging -Recurse -Force
}
