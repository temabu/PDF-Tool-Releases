param(
    [Parameter(Mandatory)]
    [ValidatePattern('^\d+\.\d+\.\d+\.\d+$')]
    [string]$Version,

    [ValidateRange(1, [int]::MaxValue)]
    [int]$ChangelogEntries = 1,

    [string]$ChangelogText = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'CHANGELOG.md')),

    [switch]$ValidateOnly
)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$gitExe = (Get-Command git -CommandType Application -ErrorAction Stop | Select-Object -First 1).Source
$releasePaths = @('src', 'Build-Release.ps1', 'Publish-ReleaseCommit.ps1', 'CHANGELOG.md', 'PDFTOOL-DIST.nsi')

function Invoke-ReleaseGit([string[]]$Arguments) {
    $result = & $gitExe --no-pager -C $root @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "Git $($Arguments[0]) failed (exit code $LASTEXITCODE). Check Git authentication and the reported error. Existing files and commits have not been rolled back."
    }
    return $result
}

function Assert-ReleaseIndex {
    $staged = @(Invoke-ReleaseGit -Arguments @('-c', 'core.quotepath=false', 'diff', '--cached', '--name-only'))
    $excluded = @($staged | Where-Object { $_ -notlike 'src/*' -and $_ -notin $releasePaths })
    if ($excluded.Count) {
        throw "Files outside the release scope are already staged: $($excluded -join ', '). Review and unstage them before releasing; they have been left untouched."
    }
    return $staged
}

$entries = [regex]::Matches($ChangelogText, '(?ms)^## (?<version>\d+\.\d+\.\d+\.\d+)[^\r\n]*\r?\n.*?(?=^## |\z)')
if ($entries.Count -lt $ChangelogEntries) {
    throw "Requested $ChangelogEntries release entries, but the changelog contains only $($entries.Count)."
}
if ($entries[0].Groups['version'].Value -ne $Version) {
    throw "The latest released changelog entry does not match version $Version."
}
$notes = ($entries | Select-Object -First $ChangelogEntries | ForEach-Object { $_.Value.Trim() }) -join "`n`n"
$message = "$Version`n`n$notes`n`nCo-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>`n"

$top = Invoke-ReleaseGit -Arguments @('rev-parse', '--show-toplevel')
if ([IO.Path]::GetFullPath($top) -ne [IO.Path]::GetFullPath($root)) {
    throw 'The release scripts must be located in the Git repository root.'
}
$gitDir = Invoke-ReleaseGit -Arguments @('rev-parse', '--absolute-git-dir')
foreach ($operation in @('MERGE_HEAD', 'CHERRY_PICK_HEAD', 'REVERT_HEAD', 'rebase-merge', 'rebase-apply')) {
    if (Test-Path -LiteralPath (Join-Path $gitDir $operation)) {
        throw 'Finish or abort the in-progress Git operation before releasing.'
    }
}
$branch = Invoke-ReleaseGit -Arguments @('symbolic-ref', '--quiet', '--short', 'HEAD')
$upstream = Invoke-ReleaseGit -Arguments @('rev-parse', '--abbrev-ref', '--symbolic-full-name', '@{upstream}')
$remote = Invoke-ReleaseGit -Arguments @('config', '--get', "branch.$branch.remote")
$mergeRef = Invoke-ReleaseGit -Arguments @('config', '--get', "branch.$branch.merge")
if ($remote -eq '.' -or $mergeRef -notlike 'refs/heads/*') {
    throw 'Configure an upstream branch on a remote repository before releasing.'
}
Invoke-ReleaseGit -Arguments @('var', 'GIT_AUTHOR_IDENT') | Out-Null
Assert-ReleaseIndex | Out-Null
Invoke-ReleaseGit -Arguments @('fetch', '--no-tags', $remote) | Out-Host
$divergence = (Invoke-ReleaseGit -Arguments @('rev-list', '--left-right', '--count', 'HEAD...@{upstream}')) -split '\s+'
if ([int]$divergence[0] -ne 0 -or [int]$divergence[1] -ne 0) {
    throw "The current branch and $upstream differ. Review and synchronize existing commits before releasing; no merge or force-push has been attempted."
}
if ($ValidateOnly) {
    Write-Host "Release Git preflight passed: $branch -> $upstream."
    return
}

Invoke-ReleaseGit -Arguments (@('add', '--') + $releasePaths) | Out-Host
$staged = @(Assert-ReleaseIndex)
if (!$staged.Count) {
    Write-Host "No application/release changes to commit; $upstream is already current."
    return
}
Invoke-ReleaseGit -Arguments @('diff', '--cached', '--check') | Out-Host
$messageFile = [IO.Path]::GetTempFileName()
try {
    [IO.File]::WriteAllText($messageFile, $message)
    Invoke-ReleaseGit -Arguments @('commit', '--file', $messageFile) | Out-Host
} finally {
    Remove-Item -LiteralPath $messageFile -Force
}
Write-Host "Pushing release $Version to $upstream..."
Invoke-ReleaseGit -Arguments @('push', $remote, "HEAD:$mergeRef") | Out-Host
Write-Host "Release $Version commit pushed to $upstream."
