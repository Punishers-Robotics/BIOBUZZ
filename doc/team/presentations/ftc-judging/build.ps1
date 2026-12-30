[CmdletBinding()]
param(
    [string]$Source,
    [ValidateRange(1, 300)]
    [int]$WordsPerMinute = 90,
    [ValidateRange(24, 30)]
    [int]$ScriptFontSize = 30,
    [switch]$CheckOnly,
    [switch]$AllowOvertime
)

$ErrorActionPreference = 'Stop'
if (-not $PSBoundParameters.ContainsKey('Source')) {
    $Source = Join-Path $PSScriptRoot 'speech.md'
}

function Read-Time([string]$text) {
    $match = [regex]::Match($text, '^(\d{1,2}):([0-5]\d)$')
    if (-not $match.Success) {
        throw "Invalid timing '$text'; use M:SS with seconds from 00 to 59."
    }
    60 * [int]$match.Groups[1].Value + [int]$match.Groups[2].Value
}

function Complete-Slide($slide) {
    foreach ($field in @('Speaker', 'Slide', 'Estimated delivery', 'Overall range')) {
        if (-not $slide[$field]) {
            throw "Missing $field in slide '$($slide.Title)'."
        }
    }
    if ($slide.Slide -notmatch '^[1-9]\d{0,3}$') {
        throw "Invalid Slide number in '$($slide.Title)': $($slide.Slide)"
    }
    $duration = Read-Time $slide['Estimated delivery']
    $window = [regex]::Match($slide['Overall range'], '^(\d{1,2}:[0-5]\d)\s*(?:-|\u2013)\s*(\d{1,2}:[0-5]\d)$')
    if (-not $window.Success) {
        throw "Invalid Overall range in '$($slide.Title)'; use M:SS - M:SS."
    }
    $start = Read-Time $window.Groups[1].Value
    $end = Read-Time $window.Groups[2].Value
    if ($duration -le 0 -or ($end - $start) -ne $duration) {
        throw "Estimated delivery must be positive and match Overall range in '$($slide.Title)'."
    }
    $scriptText = ($slide.ScriptLines -join "`n").Trim()
    if (-not $scriptText) {
        throw "Missing Script in slide '$($slide.Title)'."
    }
    $paragraphs = @([regex]::Split($scriptText, '\n\s*\n') | ForEach-Object {
        ($_ -replace '\s+', ' ').Trim()
    })
    [pscustomobject]@{
        Title = $slide.Title
        Speaker = $slide.Speaker
        Number = [int]$slide.Slide
        Duration = $duration
        Start = $start
        End = $end
        Paragraphs = $paragraphs
        Script = $paragraphs -join "`r"
        Notes = ($slide.NotesLines -join "`n").Trim()
        Sources = $slide.Sources.ToArray()
    }
}

function Read-Speech([string]$path) {
    $directory = Split-Path -Parent $path
    $current = $null
    $section = $null
    $seen = @{}
    foreach ($line in Get-Content -LiteralPath $path -Encoding UTF8) {
        if ($line -match '^## (.+?)\s*$') {
            if ($current) { Complete-Slide $current }
            $current = @{
                Title = $Matches[1]; Speaker = ''; Slide = ''
                'Estimated delivery' = ''; 'Overall range' = ''
                ScriptLines = New-Object 'System.Collections.Generic.List[string]'
                NotesLines = New-Object 'System.Collections.Generic.List[string]'
                Sources = New-Object 'System.Collections.Generic.List[string]'
            }
            $section = $null
            $seen = @{}
        } elseif (-not $current) {
            if ($line -match '^#{2,}') { throw "Unexpected heading: $line" }
        } elseif ($line -match '^\*\*(Speaker|Slide|Estimated delivery|Overall range):\*\*\s+(.+?)\s*$') {
            $field = $Matches[1]
            $value = $Matches[2]
            if ($section -or $current[$field]) {
                throw "Duplicate or misplaced $field in slide '$($current.Title)'."
            }
            $current[$field] = $value
        } elseif ($line -match '^### (Script|Notes|Sources)\s*$') {
            $section = $Matches[1]
            if ($seen.ContainsKey($section)) {
                throw "Duplicate $section section in slide '$($current.Title)'."
            }
            $seen[$section] = $true
        } elseif ($line -match '^#') {
            throw "Unexpected heading in slide '$($current.Title)': $line"
        } elseif ($section -eq 'Script') {
            if ($line -match '^\s*(?:[-*+] |\d+\. |>|```)|\*\*|__|`|\[[^\]]+\]\(') {
                throw "Script must be plain prose in slide '$($current.Title)': $line"
            }
            $current.ScriptLines.Add($line)
        } elseif ($section -eq 'Notes') {
            $current.NotesLines.Add($line)
        } elseif ($section -eq 'Sources' -and $line.Trim()) {
            if ($line -notmatch '^- \[[^\]]+\]\(([^)]+)\)\s*$') {
                throw "Expected a Markdown source link in slide '$($current.Title)': $line"
            }
            $target = $Matches[1]
            if ($target -match '^https?://') {
                if (-not [Uri]::IsWellFormedUriString($target, [UriKind]::Absolute)) {
                    throw "Invalid source URL: $target"
                }
            } else {
                if ([IO.Path]::IsPathRooted($target)) {
                    throw "Source links must be relative: $target"
                }
                $file = ($target -split '#', 2)[0] -replace '/', '\'
                if (-not (Test-Path -LiteralPath (Join-Path $directory $file) -PathType Leaf)) {
                    throw "Missing source file in slide '$($current.Title)': $target"
                }
            }
            $current.Sources.Add($line.Substring(2).Trim())
        } elseif (-not $section -and $line.Trim()) {
            throw "Unexpected text before Script in slide '$($current.Title)': $line"
        }
    }
    if (-not $current) { throw 'No slides found; use ## headings for slides.' }
    Complete-Slide $current
}

function Format-Time([int]$seconds) {
    '{0}:{1:00}' -f [int][Math]::Floor($seconds / 60), ($seconds % 60)
}

$sourcePath = (Resolve-Path -LiteralPath $Source).Path
$slides = @(Read-Speech $sourcePath)
$previousEnd = 0
$gapSeconds = 0
$readingSeconds = 0
$totalWords = 0
$number = 0
foreach ($slide in $slides) {
    $number++
    if ($slide.Number -ne $number) {
        throw "Slide numbers must follow document order; expected $number for '$($slide.Title)'."
    }
    if ($slide.Start -lt $previousEnd) {
        throw "Overall range overlaps the previous slide in '$($slide.Title)'."
    }
    $gapSeconds += $slide.Start - $previousEnd
    $previousEnd = $slide.End
    $spokenText = $slide.Script -replace '\b30579\b', 'three zero five seven nine'
    $words = [regex]::Matches($spokenText, "[\p{L}\p{N}]+(?:['\u2019][\p{L}]+)?").Count
    $readingDuration = [int][Math]::Ceiling($words * 60 / $WordsPerMinute)
    $readingSeconds += $readingDuration
    if ($readingDuration -gt $slide.Duration) {
        Write-Warning "Slide $number needs about $(Format-Time $readingDuration) at $WordsPerMinute words/minute, longer than its Markdown delivery slot $(Format-Time $slide.Duration). Adjust the wording, timing plan, or rehearsed speaking pace."
    }
    $timingLabel = 'SLIDE {0}/{1} | EST. DELIVERY {2} | OVERALL {3} - {4} / 5:00' -f
        $slide.Number, $slides.Count, (Format-Time $slide.Duration), (Format-Time $slide.Start), (Format-Time $slide.End)
    $slide | Add-Member -NotePropertyMembers @{
        Words = $words; ReadingDuration = $readingDuration; TimingLabel = $timingLabel
    }
    $totalWords += $words
}
$plannedSeconds = $slides[-1].End + 10
$readingEstimate = $readingSeconds + $gapSeconds + 10
if ($plannedSeconds -ge 300) {
    $message = "Markdown timing plan is $(Format-Time $plannedSeconds), including the ten-second reserve; it must be under 5:00."
    if (-not $AllowOvertime) { throw $message }
    Write-Warning "OVERTIME DRAFT: $message"
}
if ($readingEstimate -ge 300) {
    $message = "Word-based reading estimate is $(Format-Time $readingEstimate); it must be under 5:00 at the selected pace. Shorten Script text or use a rehearsed WordsPerMinute value."
    if (-not $AllowOvertime) { throw $message }
    Write-Warning "OVERTIME DRAFT: $message"
}
if ($plannedSeconds -ge 285 -and $plannedSeconds -lt 300) {
    Write-Warning 'The estimate leaves less than 15 seconds of margin. Shorten the speech and rehearse.'
}
$slides | Select-Object Number, Speaker, Title, Words,
    @{Name='Delivery'; Expression={ Format-Time $_.Duration }},
    @{Name='Start'; Expression={ Format-Time $_.Start }},
    @{Name='End'; Expression={ Format-Time $_.End }} | Format-Table -AutoSize | Out-Host
Write-Host "Markdown timing plan: $(Format-Time $plannedSeconds); word-based check: $(Format-Time $readingEstimate) at $WordsPerMinute words/minute ($totalWords words)."
if ($CheckOnly) {
    return [pscustomobject]@{
        Slides = $slides; TotalWords = $totalWords; PlannedSeconds = $plannedSeconds
        ReadingEstimate = $readingEstimate
    }
}

function Get-OfficeColor([string]$hex) {
    [int]::Parse($hex.Substring(0, 2), 'HexNumber') +
        256 * [int]::Parse($hex.Substring(2, 2), 'HexNumber') +
        65536 * [int]::Parse($hex.Substring(4, 2), 'HexNumber')
}

function Add-Box($slide, $x, $y, $width, $height, $color) {
    $shape = $slide.Shapes.AddShape(1, $x, $y, $width, $height)
    $shape.Fill.Solid()
    $shape.Fill.ForeColor.RGB = $color
    $shape.Line.Visible = 0
    $shape
}

function Add-Text($slide, [string]$text, $x, $y, $width, $height, $fontSize,
    $color, [bool]$bold = $false) {
    $shape = $slide.Shapes.AddTextbox(1, $x, $y, $width, $height)
    $shape.TextFrame.AutoSize = 0
    $shape.TextFrame.MarginLeft = 0
    $shape.TextFrame.MarginRight = 0
    $shape.TextFrame.MarginTop = 0
    $shape.TextFrame.MarginBottom = 0
    $shape.TextFrame.WordWrap = -1
    $range = $shape.TextFrame.TextRange
    $range.Text = $text
    $range.Font.Name = 'Arial'
    $range.Font.Size = $fontSize
    $range.Font.Color.RGB = $color
    $range.Font.Bold = $(if ($bold) { -1 } else { 0 })
    $range.ParagraphFormat.Alignment = 1
    $range.ParagraphFormat.Bullet.Visible = 0
    $range.ParagraphFormat.SpaceBefore = 0
    $range.ParagraphFormat.SpaceAfter = 0
    $shape.Width = $width
    $shape.Height = $height
    $shape
}

$navy = Get-OfficeColor '003683'
$pale = Get-OfficeColor 'EDF5FC'
$orange = Get-OfficeColor 'FFBD59'
$ink = Get-OfficeColor '171C24'
$white = Get-OfficeColor 'FFFFFF'
$muted = Get-OfficeColor '4C596B'
$outputDirectory = Join-Path $PSScriptRoot 'build'
$previewDirectory = Join-Path $outputDirectory 'slides'
$presentationPath = Join-Path $outputDirectory 'PUNISHERS-team-speech.pptx'
$stagingDirectory = Join-Path $outputDirectory ('.staging-' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $stagingDirectory -Force | Out-Null
$stagedPresentation = Join-Path $stagingDirectory 'PUNISHERS-team-speech.pptx'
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
        for ($index = 0; $index -lt $slides.Count; $index++) {
            $section = $slides[$index]
            $slide = $deck.Slides.Add($index + 1, 12)
            $slide.Name = '{0:00}-{1}' -f ($index + 1), $section.Speaker
            $slide.FollowMasterBackground = 0
            $slide.Background.Fill.Solid()
            $slide.Background.Fill.ForeColor.RGB = $white
            $slide.SlideShowTransition.AdvanceOnClick = -1
            $slide.SlideShowTransition.AdvanceOnTime = 0
            $null = Add-Box $slide 0 0 960 9 $navy
            $null = Add-Text $slide 'THE PUNISHERS  |  FTC 30579' 48 26 620 22 15 $navy $true
            $null = Add-Box $slide 748 24 164 40 $orange
            $speakerFontSize = if ($section.Speaker -eq 'To be assigned') { 18 } else { 24 }
            $name = Add-Text $slide $section.Speaker 758 28 144 32 $speakerFontSize $ink $true
            $name.Name = 'Speaker'
            $name.TextFrame.TextRange.ParagraphFormat.Alignment = 2
            $title = Add-Text $slide $section.Title 48 78 864 48 30 $navy $true
            $title.Name = 'Title'
            $null = Add-Box $slide 48 143 864 318 $pale
            $body = Add-Text $slide $section.Script 66 155 828 306 $ScriptFontSize $ink
            $body.Name = 'Read-aloud script'
            $body.TextFrame.TextRange.ParagraphFormat.SpaceAfter = 6
            $timing = Add-Text $slide $section.TimingLabel 48 478 864 22 14 $muted $true
            $timing.Name = 'Slide number and timing'
            $next = if ($index -lt $slides.Count - 1) {
                'NEXT: ' + $slides[$index + 1].Speaker.ToUpperInvariant()
            } else { 'FINISH TOGETHER' }
            $handoff = Add-Text $slide $next 590 505 322 22 12 $navy $true
            $handoff.Name = 'Next speaker'
            $handoff.TextFrame.TextRange.ParagraphFormat.Alignment = 3
            $null = Add-Text $slide 'Read the large script only. Advance manually when finished.' 48 507 510 18 11 $muted
            $notes = @(
                "SPEAKER: $($section.Speaker)"
                $section.TimingLabel
                "READING CHECK: $(Format-Time $section.ReadingDuration) at $WordsPerMinute words/minute. Slide number and timing window are read from Markdown."
                ''
                'READ ONLY THE LARGE SCRIPT:'
                ($section.Paragraphs -join "`r`n`r`n")
                ''
                "TIMING: $($section.Words) spoken-word estimate; $totalWords for the deck."
                "Markdown planning time: $(Format-Time $plannedSeconds), including $gapSeconds seconds between/outside delivery windows and a ten-second reserve after the final window."
                'Estimate only, not a timed rehearsal. Target: under 5:00.'
                $(if ($plannedSeconds -ge 300 -or $readingEstimate -ge 300) {
                    'OVERTIME DRAFT: exceeds the five-minute target. Shorten and rehearse before judging.'
                })
                '30579 counts as five spoken digits; hyphenated terms are split.'
                'Do not speak titles, name badges, pacing cues, or next-speaker labels.'
                ''
                'INTERNAL NOTES (not spoken):'
                $section.Notes
                ''
                'SOURCES (relative to speech.md; not spoken):'
                ($section.Sources -join "`r`n")
                ''
                'Draft for human review. Generated locally from Markdown; no award assessment or independent factual verification.'
            ) -join "`r`n"
            $slide.NotesPage.Shapes.Placeholders.Item(2).TextFrame.TextRange.Text = $notes
            foreach ($shape in @($name, $title, $body, $timing, $handoff)) {
                $range = $shape.TextFrame.TextRange
                if ($range.BoundHeight -gt ($shape.Height + 1)) {
                    throw "Text overflow on slide $($index + 1) '$($section.Title)', $($shape.Name): needs $($range.BoundHeight) points of height; available $($shape.Height). Shorten that field or split the slide."
                }
            }
        }
        $deck.SaveAs($stagedPresentation, 24)
        for ($index = 1; $index -le $slides.Count; $index++) {
            $imagePath = Join-Path $stagingDirectory ('slide-{0:00}.png' -f $index)
            $deck.Slides.Item($index).Export($imagePath, 'PNG', 1600, 900)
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
    if (Test-Path -LiteralPath $presentationPath) {
        [IO.File]::Replace($stagedPresentation, $presentationPath, [NullString]::Value)
    } else {
        [IO.File]::Move($stagedPresentation, $presentationPath)
    }
    New-Item -ItemType Directory -Path $previewDirectory -Force | Out-Null
    Get-ChildItem -LiteralPath $previewDirectory -File | Where-Object {
        $_.Name -match '^slide-\d+\.png$'
    } | ForEach-Object { Remove-Item -LiteralPath $_.FullName }
    Get-ChildItem -LiteralPath $stagingDirectory -Filter '*.png' -File | ForEach-Object {
        Move-Item -LiteralPath $_.FullName -Destination $previewDirectory
    }
    Write-Host "Built: $presentationPath"
    Write-Host "Previews: $previewDirectory"
} finally {
    Remove-Item -LiteralPath $stagingDirectory -Recurse -Force
}
