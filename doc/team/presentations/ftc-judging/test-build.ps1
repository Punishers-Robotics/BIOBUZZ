$ErrorActionPreference = 'Stop'
$builder = Join-Path $PSScriptRoot 'build.ps1'
$fixtures = Join-Path $PSScriptRoot ('build\tests-' + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $fixtures -Force | Out-Null
$utf8 = New-Object System.Text.UTF8Encoding($false)
$valid = @'
# Test speech

## First slide

**Slide:** 1
**Speaker:** Student
**Estimated delivery:** 0:03
**Overall range:** 0:00 - 0:03

### Script

Hello
team.

Thank you.

### Notes

Internal only, not spoken.

### Sources

- [Fixture source](valid.md)
'@
$valid = $valid -replace "`r`n", "`n"

function Write-Fixture([string]$name, [string]$text) {
    $path = Join-Path $fixtures $name
    [IO.File]::WriteAllText($path, $text, $utf8)
    $path
}

function Assert-Rejected([string]$name, [string]$text, [string]$message, [switch]$AllowOvertime) {
    $path = Write-Fixture $name $text
    try {
        $null = & $builder -Source $path -CheckOnly -AllowOvertime:$AllowOvertime
    } catch {
        if ($_.Exception.Message -notlike $message) { throw }
        return
    }
    throw "Expected failure: $name"
}

try {
    $path = Write-Fixture 'valid.md' $valid
    $result = & $builder -Source $path -CheckOnly
    if ($result.Slides.Count -ne 1 -or $result.TotalWords -ne 4 -or
        $result.PlannedSeconds -ne 13 -or
        $result.Slides[0].Number -ne 1 -or $result.Slides[0].Duration -ne 3 -or
        $result.Slides[0].TimingLabel -cne 'SLIDE 1/1 | EST. DELIVERY 0:03 | OVERALL 0:00 - 0:03 / 5:00' -or
        $result.Slides[0].Script -cne "Hello team.`rThank you.") {
        throw 'Wrapped prose, paragraph separation, or single-slide timing regressed.'
    }
    $second = @'

## A changed title

**Slide:** 2
**Speaker:** Another student
**Estimated delivery:** 0:04
**Overall range:** 0:06 - 0:10

### Script

30579 learns.
'@
    $path = Write-Fixture 'two.md' ($valid + "`n" + $second)
    $result = & $builder -Source $path -CheckOnly
    if ($result.Slides.Count -ne 2 -or $result.Slides[1].Title -cne 'A changed title' -or
        $result.Slides[1].Speaker -cne 'Another student' -or
        $result.Slides[1].Script -cne '30579 learns.' -or
        $result.Slides[0].TimingLabel -cne 'SLIDE 1/2 | EST. DELIVERY 0:03 | OVERALL 0:00 - 0:03 / 5:00' -or
        $result.Slides[1].Number -ne 2 -or $result.Slides[1].Duration -ne 4 -or
        $result.Slides[1].TimingLabel -cne 'SLIDE 2/2 | EST. DELIVERY 0:04 | OVERALL 0:06 - 0:10 / 5:00' -or
        $result.TotalWords -ne 10 -or $result.PlannedSeconds -ne 20) {
        throw 'Editable title/speaker/script, spoken digits, or dynamic handoffs regressed.'
    }
    $faster = & $builder -Source $path -CheckOnly -WordsPerMinute 120
    if ($faster.Slides[1].TimingLabel -cne 'SLIDE 2/2 | EST. DELIVERY 0:04 | OVERALL 0:06 - 0:10 / 5:00' -or
        $faster.Slides[1].ReadingDuration -ne 3) {
        throw 'The reading check overwrote the authoritative Markdown timing.'
    }
    $path = Write-Fixture 'manual-timing.md' ($valid.Replace('0:03', '0:05'))
    $manual = & $builder -Source $path -CheckOnly
    if ($manual.Slides[0].Duration -ne 5 -or $manual.Slides[0].ReadingDuration -ne 3 -or
        $manual.Slides[0].TimingLabel -cne 'SLIDE 1/1 | EST. DELIVERY 0:05 | OVERALL 0:00 - 0:05 / 5:00' -or
        $manual.PlannedSeconds -ne 15) {
        throw 'Edited Markdown delivery and overall range did not control the slide.'
    }
    Assert-Rejected 'missing-speaker.md' ($valid.Replace('**Speaker:** Student', '')) '*Missing Speaker*'
    Assert-Rejected 'missing-timing.md' ($valid.Replace('**Estimated delivery:** 0:03', '')) '*Missing Estimated delivery*'
    Assert-Rejected 'bad-time.md' ($valid.Replace('0:03', '0:60')) '*Invalid timing*'
    Assert-Rejected 'mismatched-window.md' ($valid.Replace('**Estimated delivery:** 0:03', '**Estimated delivery:** 0:04')) '*match Overall range*'
    Assert-Rejected 'bad-number.md' ($valid.Replace('**Slide:** 1', '**Slide:** 2')) '*numbers must follow document order*'
    Assert-Rejected 'overlap.md' ($valid + "`n" + $second.Replace('0:06 - 0:10', '0:02 - 0:06')) '*range overlaps*'
    Assert-Rejected 'long-plan.md' ($valid.Replace('0:03', '4:50')) '*must be under 5:00*'
    Assert-Rejected 'missing-script.md' ($valid.Replace("Hello`nteam.`n`nThank you.", '')) '*Missing Script*'
    Assert-Rejected 'bad-heading.md' ($valid.Replace('### Script', '### Scirpt')) '*Unexpected heading*'
    Assert-Rejected 'duplicate-script.md' ($valid.Replace('### Notes', "### Script`n`nAgain.`n`n### Notes")) '*Duplicate Script*'
    Assert-Rejected 'missing-source.md' ($valid.Replace('(valid.md)', '(missing.md)')) '*Missing source file*'
    Assert-Rejected 'markup.md' ($valid.Replace('Hello', '**Hello**')) '*Script must be plain prose*'
    Assert-Rejected 'long.md' ($valid.Replace('Hello', ('extra ' * 500))) '*must be under 5:00*'
    $path = Write-Fixture 'overtime-plan.md' ($valid.Replace('0:03', '4:50'))
    $draft = & $builder -Source $path -CheckOnly -AllowOvertime -WarningVariable draftWarnings -WarningAction SilentlyContinue
    if ($draft.PlannedSeconds -ne 300 -or $draft.Slides[0].Duration -ne 290 -or
        $draft.Slides[0].TimingLabel -cne 'SLIDE 1/1 | EST. DELIVERY 4:50 | OVERALL 0:00 - 4:50 / 5:00' -or
        @($draftWarnings | Where-Object { "$_" -like 'OVERTIME DRAFT:*' }).Count -ne 1) {
        throw 'Overtime draft did not preserve the Markdown plan and warn explicitly.'
    }
    $path = Write-Fixture 'overtime-reading.md' ($valid.Replace('Hello', ('extra ' * 500)))
    $draft = & $builder -Source $path -CheckOnly -AllowOvertime -WarningVariable draftWarnings -WarningAction SilentlyContinue
    if ($draft.ReadingEstimate -lt 300 -or
        @($draftWarnings | Where-Object { "$_" -like 'OVERTIME DRAFT:*' }).Count -ne 1) {
        throw 'Overtime reading check did not require an explicit draft warning.'
    }
    Assert-Rejected 'overtime-invalid-range.md' ($valid.Replace('**Estimated delivery:** 0:03', '**Estimated delivery:** 0:04')) '*match Overall range*' -AllowOvertime
    Write-Host 'Passed: Markdown editing, paragraph handling, timing, metadata, sources, markup, and time-limit checks.'
} finally {
    Remove-Item -LiteralPath $fixtures -Recurse -Force
}
