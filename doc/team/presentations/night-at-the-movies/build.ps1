param(
    [string]$TypstPath = 'typst'
)

$ErrorActionPreference = 'Stop'
$version = & $TypstPath --version
if ($LASTEXITCODE -ne 0) {
    throw "Unable to read the Typst version (exit $LASTEXITCODE)."
}
if ($version -notmatch '^typst 0\.15\.1(?:\s|$)') {
    throw "Expected Typst 0.15.1, got: $version. See the portfolio README for setup."
}

$repositoryRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..\..')).Path
$fontDirectory = (Resolve-Path (Join-Path $PSScriptRoot '..\..\portfolio\fonts')).Path
$outputDirectory = Join-Path $PSScriptRoot 'build'
$inputFile = Join-Path $PSScriptRoot 'flyer.typ'
$outputFile = Join-Path $outputDirectory 'Night-at-the-Movies.pdf'
New-Item -ItemType Directory -Force -Path $outputDirectory | Out-Null

& $TypstPath compile --root $repositoryRoot --ignore-system-fonts --font-path $fontDirectory $inputFile $outputFile
if ($LASTEXITCODE -ne 0) {
    throw "Flyer build failed (exit $LASTEXITCODE). Any previous PDF is stale."
}

Write-Output "Built: $outputFile"
