$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$gitExe = (Get-Command git -CommandType Application -ErrorAction Stop | Select-Object -First 1).Source
$work = Join-Path ([IO.Path]::GetTempPath()) "PdfTool-ReleaseGitTests-$([guid]::NewGuid().ToString('N'))"
$checkout = Join-Path $work 'checkout'
$remote = Join-Path $work 'remote.git'

function Assert($condition, [string]$message) {
    if (!$condition) { throw $message }
}

function Git([string]$directory, [string[]]$arguments) {
    [string[]]$location = if ($directory -eq $remote) { @("--git-dir=$directory") } else { @('-C', $directory) }
    $result = & $gitExe --no-pager @location @arguments
    Assert ($LASTEXITCODE -eq 0) "Fixture Git command failed: $($arguments[0])"
    return $result
}

function Reject([scriptblock]$action, [string]$message) {
    $rejected = $false
    try { & $action | Out-Host }
    catch {
        Assert ($_.Exception.Message -match $message) "Unexpected failure: $_"
        $rejected = $true
    }
    Assert $rejected "Expected failure matching '$message'."
}

try {
    New-Item -ItemType Directory -Path $checkout | Out-Null
    Git $work @('init', '--bare', '--initial-branch=main', $remote) | Out-Null
    Git $checkout @('init', '--initial-branch=main') | Out-Null
    Git $checkout @('config', 'user.name', 'Release integration test')
    Git $checkout @('config', 'user.email', 'release-test@example.invalid')
    Git $checkout @('config', 'commit.gpgsign', 'false')
    $hooks = New-Item -ItemType Directory -Path (Join-Path $work 'empty-hooks')
    Git $checkout @('config', 'core.hooksPath', $hooks.FullName)
    foreach ($name in @('Build-Release.ps1', 'Publish-ReleaseCommit.ps1', 'CHANGELOG.md', 'PDFTOOL-DIST.nsi')) {
        Copy-Item -LiteralPath (Join-Path $repo $name) -Destination (Join-Path $checkout $name)
    }
    New-Item -ItemType Directory -Path (Join-Path $checkout 'src') | Out-Null
    $source = Join-Path $checkout 'src\application.txt'
    $settings = Join-Path $checkout 'pdfsettings.json'
    [IO.File]::WriteAllText($source, "original`n")
    [IO.File]::WriteAllText($settings, "{`"local`": 1}`n")
    Git $checkout @('add', '--all')
    Git $checkout @('commit', '-m', 'Fixture baseline') | Out-Null
    Git $checkout @('remote', 'add', 'origin', $remote)
    Git $checkout @('push', '--set-upstream', 'origin', 'main') | Out-Null

    $script = Join-Path $checkout 'Publish-ReleaseCommit.ps1'
    $text = [IO.File]::ReadAllText((Join-Path $checkout 'CHANGELOG.md'))
    $entries = [regex]::Matches($text, '(?ms)^## (?<version>\d+\.\d+\.\d+\.\d+)[^\r\n]*\r?\n.*?(?=^## |\z)')
    Assert ($entries.Count -ge 4) 'Four released changelog entries are needed for this test.'
    $version = $entries[0].Groups['version'].Value
    $baseline = Git $checkout @('rev-parse', 'HEAD')
    Reject { & $script -Version $version -ChangelogEntries ($entries.Count + 1) -ValidateOnly } 'Requested'
    Reject { & $script -Version '9999.0.0.0' -ValidateOnly } 'does not match'
    Assert ((Git $checkout @('rev-parse', 'HEAD')) -eq $baseline) 'Invalid notes created a commit.'

    [IO.File]::WriteAllText($source, "release change`n")
    [IO.File]::WriteAllText((Join-Path $checkout 'src\new.txt'), "new application file`n")
    [IO.File]::WriteAllText($settings, "{`"local`": 2}`n")
    [IO.File]::WriteAllText((Join-Path $checkout 'reference.txt'), "local reference`n")
    Git $checkout @('add', '--', 'pdfsettings.json')
    Reject { & $script -Version $version } 'outside the release scope'
    Assert ((Git $checkout @('diff', '--cached', '--name-only')) -eq 'pdfsettings.json') 'Excluded staged file was altered.'
    Git $checkout @('restore', '--staged', '--', 'pdfsettings.json')

    $gitDir = Git $checkout @('rev-parse', '--absolute-git-dir')
    $operation = Join-Path $gitDir 'CHERRY_PICK_HEAD'
    [IO.File]::WriteAllText($operation, "$baseline`n")
    try {
        Reject { & $script -Version $version } 'in-progress Git operation'
    } finally {
        Remove-Item -LiteralPath $operation -Force
    }
    & $script -Version $version -ChangelogEntries 4
    $head = Git $checkout @('rev-parse', 'HEAD')
    Assert ($head -ne $baseline) 'Release commit was not created.'
    Assert ((Git $remote @('rev-parse', 'refs/heads/main')) -eq $head) 'Release commit was not pushed.'
    $body = (Git $checkout @('log', '-1', '--format=%B')) -join "`n"
    $notes = ($entries | Select-Object -First 4 | ForEach-Object { $_.Value.Trim() }) -join "`n`n"
    $expected = "$version`n`n$notes`n`nCo-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>"
    Assert ($body.Trim().Replace("`r`n", "`n") -ceq $expected.Trim().Replace("`r`n", "`n")) 'Commit subject, four entries or co-author trailer is incorrect.'
    Assert ((Git $checkout @('show', 'HEAD:src/new.txt')) -eq 'new application file') 'New application source was not committed.'
    Assert ((Git $checkout @('show', 'HEAD:pdfsettings.json')) -eq '{"local": 1}') 'Local settings were committed.'
    Assert (!@(Git $checkout @('ls-tree', '--name-only', 'HEAD', '--', 'reference.txt')).Count) 'Reference file was committed.'
    Assert ((Git $checkout @('diff', '--name-only')) -eq 'pdfsettings.json') 'Local settings changes were not preserved.'
    & $script -Version $version
    Assert ((Git $checkout @('rev-parse', 'HEAD')) -eq $head) 'No-change release created an empty commit.'

    [IO.File]::WriteAllText($source, "next release change`n")
    & $script -Version $version
    $body = (Git $checkout @('log', '-1', '--format=%B')) -join "`n"
    Assert ([regex]::Matches($body, '(?m)^## \d+\.').Count -eq 1) 'Default commit body did not contain exactly one release entry.'
    $pushed = Git $checkout @('rev-parse', 'HEAD')
    $rejectHook = Join-Path $remote 'hooks\pre-receive'
    [IO.File]::WriteAllText($rejectHook, "#!/bin/sh`nexit 1`n")
    [IO.File]::WriteAllText($source, "push failure change`n")
    Reject { & $script -Version $version } 'Git push failed'
    $retained = Git $checkout @('rev-parse', 'HEAD')
    Assert ($retained -ne $pushed) 'Failed push did not retain the local commit.'
    Assert ((Git $remote @('rev-parse', 'refs/heads/main')) -eq $pushed) 'Rejected push changed the remote.'
    Reject { & $script -Version $version -ValidateOnly } 'differ'
    Assert ((Git $checkout @('rev-parse', 'HEAD')) -eq $retained) 'Divergence validation changed local history.'

    Git $checkout @('remote', 'set-url', 'origin', (Join-Path $work 'missing.git'))
    [IO.File]::WriteAllText($source, "fetch failure change`n")
    Reject { & $script -Version $version } 'Git fetch failed'
    Assert (!@(Git $checkout @('diff', '--cached', '--name-only')).Count) 'Failed fetch staged changes.'
    Assert ((Git $checkout @('rev-parse', 'HEAD')) -eq $retained) 'Failed fetch changed local history.'
    Write-Host 'PASS: version/changelog commit messages, scope exclusions, upstream pushes, no-change releases, preflight failures and retained commits after rejected pushes.'
} finally {
    if (Test-Path -LiteralPath $work) { Remove-Item -LiteralPath $work -Recurse -Force }
}
