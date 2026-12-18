param(
    [string]$NsisPath,

    [ValidateSet('None', 'Patch', 'Minor', 'Major')]
    [string]$VersionChange = 'None',

    [ValidateRange(1, [int]::MaxValue)]
    [int]$ChangelogEntries = 1
)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$project = Join-Path $root 'src\PdfTool.App\PdfTool.App.csproj'
$signScript = Join-Path $root 'Codesigning-encrypt.ps1'
$releaseGit = Join-Path $root 'Publish-ReleaseCommit.ps1'
$nsisScript = Join-Path $root 'PDFTOOL-DIST.nsi'
$qpdf = Join-Path $root 'qpdf'
$output = Join-Path $root 'dist\PDFTool-Setup.exe'

if (-not $NsisPath) {
    $nsis = Get-Command 'makensis.exe' -CommandType Application -ErrorAction SilentlyContinue
    if ($nsis) {
        $NsisPath = $nsis.Source
    } else {
        $NsisPath = Join-Path $env:USERPROFILE 'OneDrive - ING\Documents\Apps2\NSISPortable\App\NSIS\makensis.exe'
    }
}
if (-not (Test-Path -LiteralPath $NsisPath -PathType Leaf)) {
    throw "NSIS compiler not found at '$NsisPath'. Supply its path with -NsisPath."
}
if (-not (Test-Path -LiteralPath (Join-Path $qpdf 'bin\qpdf.exe') -PathType Leaf)) {
    throw "Bundled QPDF not found in '$qpdf'."
}
if (-not (Get-Command 'dotnet' -CommandType Application -ErrorAction SilentlyContinue)) {
    throw 'The .NET SDK was not found on PATH.'
}

$versionLine = Select-String -LiteralPath $nsisScript -Pattern '^\s*!define VERSION "(\d+\.\d+\.\d+\.\d+)"$'
if (-not $versionLine) {
    throw 'The four-part installer VERSION could not be found in PDFTOOL-DIST.nsi.'
}
$installerVersion = $versionLine.Matches[0].Groups[1].Value
[xml]$projectXml = Get-Content -LiteralPath $project -Raw
$appVersion = $projectXml.Project.PropertyGroup.Version
if ($appVersion -ne $installerVersion) {
    throw "Application version '$appVersion' does not match installer version '$installerVersion'."
}

$version = [version]$appVersion
$releaseVersion = switch ($VersionChange) {
    'Major' { "$($version.Major + 1).0.0.0" }
    'Minor' { "$($version.Major).$($version.Minor + 1).0.0" }
    'Patch' { "$($version.Major).$($version.Minor).$($version.Build + 1).0" }
    'None' { $appVersion }
}
$changelogPath = Join-Path $root 'CHANGELOG.md'
$changelog = [IO.File]::ReadAllText($changelogPath)
$unreleased = [regex]::Match($changelog, '(?ms)^## Unreleased\r?\n(?<notes>.*?)(?=^## |\z)')
if (-not $unreleased.Success) {
    throw 'CHANGELOG.md must contain an Unreleased section for approved session changes.'
}
if ($VersionChange -ne 'None' -and [string]::IsNullOrWhiteSpace($unreleased.Groups['notes'].Value)) {
    throw 'Add approved changes to the Unreleased changelog section before incrementing the version.'
}
if (-not [string]::IsNullOrWhiteSpace($unreleased.Groups['notes'].Value) -and $changelog -match "(?m)^## $([regex]::Escape($releaseVersion))(?:\s|$)") {
    throw "CHANGELOG.md already contains version $releaseVersion."
}
if (-not [string]::IsNullOrWhiteSpace($unreleased.Groups['notes'].Value)) {
    $date = Get-Date -Format 'yyyy-MM-dd'
    $entry = "## Unreleased`r`n`r`n## $releaseVersion - $date`r`n" + $unreleased.Groups['notes'].Value
    $changelog = $changelog.Remove($unreleased.Index, $unreleased.Length).Insert($unreleased.Index, $entry)
}

& $releaseGit -Version $releaseVersion -ChangelogEntries $ChangelogEntries -ChangelogText $changelog -ValidateOnly

$stage = Join-Path ([IO.Path]::GetTempPath()) ("PDFTool-release-" + [guid]::NewGuid().ToString('N'))
$publish = Join-Path $stage 'PdfTool'
$installer = Join-Path $stage 'PDFTool-Setup.exe'
$stageCreated = $false

try {
    New-Item -ItemType Directory -Path $stage -ErrorAction Stop | Out-Null
    $stageCreated = $true

    Write-Host "Publishing self-contained application $releaseVersion..."
    & dotnet publish $project -c Release -r win-x64 --self-contained true "-p:Version=$releaseVersion" -o $publish
    if ($LASTEXITCODE -ne 0) {
        throw "Application publish failed (exit code $LASTEXITCODE)."
    }
    foreach ($name in @('PdfTool.App.exe', 'PdfTool.App.dll')) {
        $fileVersion = [Diagnostics.FileVersionInfo]::GetVersionInfo((Join-Path $publish $name)).FileVersion
        if ($fileVersion -ne $releaseVersion) {
            throw "Published $name version '$fileVersion' does not match '$releaseVersion'."
        }
    }
    [IO.File]::WriteAllText((Join-Path $publish 'CHANGELOG.md'), $changelog)
    $qpdfCopyright = & (Join-Path $qpdf 'bin\qpdf.exe') --copyright
    if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace(($qpdfCopyright -join "`r`n"))) {
        throw 'Could not obtain the bundled QPDF copyright and license notice.'
    }
    $qpdfPublish = Join-Path $publish 'qpdf'
    New-Item -ItemType Directory -Path $qpdfPublish -ErrorAction Stop | Out-Null
    Copy-Item -LiteralPath (Join-Path $qpdf 'bin') -Destination $qpdfPublish -Recurse
    Copy-Item -LiteralPath (Join-Path $root 'LICENSE') -Destination (Join-Path $qpdfPublish 'LICENSE.txt')
    [IO.File]::WriteAllText((Join-Path $qpdfPublish 'NOTICE.txt'), ($qpdfCopyright -join "`r`n") + "`r`n")

    Write-Host 'Signing application...'
    & $signScript -Target Application -ReleaseRoot $stage

    Write-Host 'Building installer...'
    & $NsisPath "/DVERSION=$releaseVersion" "/DDISTDIR=$publish" "/DSETUP_OUTFILE=$installer" $nsisScript
    if ($LASTEXITCODE -ne 0) {
        throw "NSIS failed (exit code $LASTEXITCODE)."
    }

    Write-Host 'Signing installer...'
    & $signScript -Target Installer -ReleaseRoot $stage

    New-Item -ItemType Directory -Path (Split-Path -Parent $output) -Force | Out-Null
    Copy-Item -LiteralPath $installer -Destination $output -Force
    if ($releaseVersion -ne $appVersion) {
        $projectText = [IO.File]::ReadAllText($project).Replace("<Version>$appVersion</Version>", "<Version>$releaseVersion</Version>")
        $nsisText = [IO.File]::ReadAllText($nsisScript).Replace("!define VERSION `"$appVersion`"", "!define VERSION `"$releaseVersion`"")
        [IO.File]::WriteAllText($project, $projectText)
        [IO.File]::WriteAllText($nsisScript, $nsisText)
    }
    if (-not [string]::IsNullOrWhiteSpace($unreleased.Groups['notes'].Value)) {
        [IO.File]::WriteAllText($changelogPath, $changelog)
    }
    Write-Host "Release $releaseVersion installer ready: $output"
    & $releaseGit -Version $releaseVersion -ChangelogEntries $ChangelogEntries
} finally {
    if ($stageCreated -and (Test-Path -LiteralPath $stage)) {
        Remove-Item -LiteralPath $stage -Recurse -Force
    }
}
