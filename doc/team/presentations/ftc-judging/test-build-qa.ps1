param([string]$Presentation)

$ErrorActionPreference = 'Stop'
$builder = Join-Path $PSScriptRoot 'build-qa.ps1'
$source = Join-Path $PSScriptRoot 'q-and-a.md'
$text = (Get-Content -LiteralPath $source -Raw -Encoding UTF8) -replace "`r`n", "`n"
$hash = (Get-FileHash -LiteralPath $source).Hash
$slides = @(& $builder -CheckOnly)
if ($slides.Count -ne 12) { throw 'Expected twelve questions in the current study guide.' }
if ($slides[3].Answer -notmatch "tips\.`rFor the intake") {
    throw 'Wrapped lines should collapse and answer paragraphs should remain separate.'
}
if ($slides[0].Cue -cne 'Discuss > Prototype > Test > Refine.') {
    throw 'The source memory cue was not preserved.'
}
$fixture = Join-Path ([IO.Path]::GetTempPath()) ('qa-test-' + [Guid]::NewGuid().ToString('N') + '.md')

function Expect-Rejection([string]$name, [string]$content, [string]$expected) {
    [IO.File]::WriteAllText($fixture, $content)
    $message = $null
    try { $null = & $builder -Source $fixture -CheckOnly } catch { $message = $_.Exception.Message }
    if (-not $message -or $message -notmatch $expected) {
        throw "Test '$name' expected '$expected'; received '$message'."
    }
}

try {
    $label = [regex]::new('(?m)^\*\*Memory cue:\*\*.*\n')
    Expect-Rejection 'missing memory cue' ($label.Replace($text, '', 1)) 'Missing Memory cue'
    Expect-Rejection 'duplicate field' ($text.Replace('**Question:** Walk', "**Question:** Duplicate`n`n**Question:** Walk")) 'Duplicate Question'
    Expect-Rejection 'nonconsecutive number' ($text.Replace('## 2. Major', '## 3. Major')) 'consecutive'
    Expect-Rejection 'malformed heading' ($text.Replace('## 2. Major', '## Two. Major')) 'heading'
    Expect-Rejection 'answer markup' ($text.Replace('We start each practice', '**We** start each practice')) 'plain text'
    Expect-Rejection 'empty guide' '# No questions' 'No numbered'
    if ((Get-FileHash -LiteralPath $source).Hash -ne $hash) {
        throw 'Checking the guide must not rewrite the source.'
    }
    Write-Host 'Q&A parser regression checks passed.'
} finally {
    if (Test-Path -LiteralPath $fixture) { Remove-Item -LiteralPath $fixture }
}

if ($Presentation) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = [IO.Compression.ZipFile]::OpenRead((Resolve-Path -LiteralPath $Presentation).Path)
    try {
        foreach ($item in $slides) {
            $reader = New-Object IO.StreamReader($zip.GetEntry("ppt/slides/slide$($item.Number).xml").Open())
            try { [xml]$xml = $reader.ReadToEnd() } finally { $reader.Dispose() }
            $ns = New-Object Xml.XmlNamespaceManager($xml.NameTable)
            $ns.AddNamespace('p', 'http://schemas.openxmlformats.org/presentationml/2006/main')
            $ns.AddNamespace('a', 'http://schemas.openxmlformats.org/drawingml/2006/main')
            foreach ($pair in @(@('Question', $item.Question), @('Answer', $item.Answer),
                @('Memory cue', ('REMEMBER: ' + $item.Cue)))) {
                $shape = $xml.SelectSingleNode("//p:sp[p:nvSpPr/p:cNvPr[@name='$($pair[0])']]", $ns)
                if (-not $shape) { throw "Missing $($pair[0]) on slide $($item.Number)." }
                $actual = ($shape.SelectNodes('.//a:t', $ns) | ForEach-Object { $_.InnerText }) -join ' '
                if (($actual -replace '\s+', ' ').Trim() -cne ($pair[1] -replace '\s+', ' ').Trim()) {
                    throw "Saved text mismatch on slide $($item.Number): $($pair[0])."
                }
            }
            if ($xml.SelectNodes('//p:transition[@advTm]', $ns).Count) {
                throw 'Study slides must advance manually.'
            }
            $reader = New-Object IO.StreamReader($zip.GetEntry("ppt/notesSlides/notesSlide$($item.Number).xml").Open())
            try { [xml]$notes = $reader.ReadToEnd() } finally { $reader.Dispose() }
            $ns = New-Object Xml.XmlNamespaceManager($notes.NameTable)
            $ns.AddNamespace('a', 'http://schemas.openxmlformats.org/drawingml/2006/main')
            $actual = ($notes.SelectNodes('//a:t', $ns) | ForEach-Object { $_.InnerText }) -join ' '
            if (($actual -replace '\s+', ' ').IndexOf(
                ($item.Notes -replace '\s+', ' '), [StringComparison]::Ordinal) -lt 0) {
                throw "Saved study notes mismatch on slide $($item.Number)."
            }
        }
        if (@($zip.Entries | Where-Object { $_.FullName -match '^ppt/slides/slide\d+\.xml$' }).Count -ne $slides.Count) {
            throw 'Saved slide count does not match the source.'
        }
        Write-Host 'All saved questions, answers, memory cues and study notes match Markdown; advancement is manual.'
    } finally { $zip.Dispose() }
}
