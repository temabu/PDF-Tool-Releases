param([int]$Port = 5187)

$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$qpdf = Join-Path $repo 'qpdf\bin\qpdf.exe'
$work = Join-Path ([IO.Path]::GetTempPath()) "PdfTool-WatermarkTests-$([guid]::NewGuid().ToString('N'))"
$appOutput = Join-Path $work 'app'
$server = $null

function Assert($condition, [string]$message) {
    if (!$condition) { throw $message }
}
function Qpdf([string[]]$arguments) {
    $result = & $qpdf @arguments
    Assert ($LASTEXITCODE -eq 0) "qpdf failed: $result"
    return $result
}
function Pdf([string]$path) {
    return (Qpdf @('--json', '--json-key=pages', '--json-key=qpdf', $path) | Out-String | ConvertFrom-Json -AsHashtable)
}
function PageForms($pdf, [int]$page) {
    $objects = $pdf.qpdf[1]
    $resources = $objects["obj:$($pdf.pages[$page - 1].object)"].value['/Resources']
    if ($resources -is [string]) { $resources = $objects["obj:$resources"].value }
    $forms = $resources['/XObject']
    if ($forms -is [string]) { $forms = $objects["obj:$forms"].value }
    if ($forms) {
        foreach ($reference in $forms.Values) { $objects["obj:$reference"].stream.dict }
    }
}
function Post([hashtable]$body, [string]$endpoint = 'multifile') {
    return Invoke-RestMethod "$base/api/$endpoint" -Method Post -Headers @{ 'X-PdfTool' = '1' } `
        -ContentType 'application/json' -Body ($body | ConvertTo-Json)
}
function Batch([string]$mark, [string]$output, [hashtable]$extra = @{}) {
    $body = @{
        folder = $source; recursive = $true; outputFolder = $output; useAsRoot = $true
        action = 'watermark'; mark = $mark; method = 'overlay'; retain = $true
    }
    foreach ($key in $extra.Keys) { $body[$key] = $extra[$key] }
    return Post $body
}
function Reject([hashtable]$extra) {
    try { Batch 'qr' $output $extra | Out-Null; throw 'Expected HTTP 400.' }
    catch {
        Assert ($_.Exception.Response.StatusCode -eq 400) "Expected HTTP 400: $_"
    }
}

try {
    & dotnet build (Join-Path $repo 'src\PdfTool.App') --no-restore -o $appOutput
    Assert ($LASTEXITCODE -eq 0) 'Build failed.'
    $previousBuild = Get-Content (Join-Path $appOutput 'build-id.txt') -Raw
    & dotnet build (Join-Path $repo 'src\PdfTool.App') --no-restore -o $appOutput
    Assert ($LASTEXITCODE -eq 0) 'Rebuild failed.'
    Assert ((Get-Content (Join-Path $appOutput 'build-id.txt') -Raw) -ne $previousBuild) 'Rebuild did not update the refresh-reminder identifier.'
    $source = (New-Item (Join-Path $work 'source') -ItemType Directory -Force).FullName
    $nested = (New-Item (Join-Path $source 'nested') -ItemType Directory).FullName
    $output = (New-Item (Join-Path $work 'output') -ItemType Directory).FullName
    $temp = (New-Item (Join-Path $work 'temp') -ItemType Directory).FullName
    $portrait = Join-Path $repo 'Templates\watermark-draft-a4-24pct.pdf'
    $landscape = Join-Path $repo 'Templates\watermark-draft-16x9-24pct.pdf'
    Copy-Item $portrait (Join-Path $source 'portrait.pdf')
    Copy-Item $landscape (Join-Path $nested 'landscape.pdf')
    Qpdf @('--empty', '--pages', $portrait, $landscape, '--', (Join-Path $source 'two.pdf')) | Out-Null
    $stamp = [datetime]'2020-01-02T03:04:05'
    Get-ChildItem $source -Filter '*.pdf' -Recurse | ForEach-Object { $_.LastWriteTime = $stamp }
    $settings = Join-Path $work 'settings.json'
    @{ source_path = $source; output_path = $output } | ConvertTo-Json | Set-Content $settings

    $start = [Diagnostics.ProcessStartInfo]::new('dotnet')
    $start.WorkingDirectory = Join-Path $repo 'src\PdfTool.App'
    foreach ($arg in @((Join-Path $appOutput 'PdfTool.App.dll'),
        '--urls', "http://127.0.0.1:$Port", '--no-browser')) { $start.ArgumentList.Add($arg) }
    $start.UseShellExecute = $false
    $start.Environment['PDFTOOL_SETTINGS'] = $settings
    $start.Environment['TEMP'] = $temp
    $start.Environment['TMP'] = $temp
    $server = [Diagnostics.Process]::Start($start)
    $base = "http://127.0.0.1:$Port"
    $ready = $false
    for ($i = 0; $i -lt 50; $i++) {
        if ($server.HasExited) { throw 'Test server exited before becoming ready.' }
        try {
            $activeSettings = Invoke-RestMethod "$base/api/settings"
            Assert ($activeSettings.sourceRoot -eq $source -and $activeSettings.outputRoot -eq $output) 'Port is serving another application; choose a different -Port.'
            $ready = $true
            break
        }
        catch [System.Net.Http.HttpRequestException] { Start-Sleep -Milliseconds 200 }
    }
    Assert $ready 'Test server did not become ready.'
    $dropSentinel = Join-Path $temp 'PdfTool\drop\duplicate-launch-sentinel.pdf'
    Copy-Item -LiteralPath $portrait -Destination $dropSentinel
    $duplicateStart = [Diagnostics.ProcessStartInfo]::new('dotnet')
    $duplicateStart.WorkingDirectory = $start.WorkingDirectory
    foreach ($arg in $start.ArgumentList) { $duplicateStart.ArgumentList.Add($arg) }
    $duplicateStart.UseShellExecute = $false
    $duplicateStart.RedirectStandardOutput = $true
    $duplicateStart.RedirectStandardError = $true
    foreach ($key in @('PDFTOOL_SETTINGS', 'TEMP', 'TMP')) { $duplicateStart.Environment[$key] = $start.Environment[$key] }
    $duplicate = [Diagnostics.Process]::Start($duplicateStart)
    try {
        $duplicateOutput = $duplicate.StandardOutput.ReadToEndAsync()
        $duplicateErrors = $duplicate.StandardError.ReadToEndAsync()
        if (!$duplicate.WaitForExit(10000)) {
            Stop-Process -Id $duplicate.Id -Force
            throw 'Duplicate launch did not exit promptly.'
        }
        Assert ($duplicate.ExitCode -eq 0) 'Duplicate launch did not exit successfully.'
        Assert ($duplicateOutput.GetAwaiter().GetResult().Trim() -eq 'PDF Tool is already running.') 'Duplicate launch did not show just the friendly message.'
        Assert ([string]::IsNullOrWhiteSpace($duplicateErrors.GetAwaiter().GetResult())) 'Duplicate launch emitted error output.'
        Assert (Test-Path -LiteralPath $dropSentinel) 'Duplicate launch cleared staged dropped files.'
        Assert (!$server.HasExited) 'Duplicate launch stopped the original server.'
        Assert ((Invoke-RestMethod "$base/api/settings").sourceRoot -eq $source) 'Original server stopped responding after duplicate launch.'
    } finally {
        $duplicate.Dispose()
    }
    Assert ($activeSettings.buildId -eq (Get-Content (Join-Path $appOutput 'build-id.txt') -Raw).Trim()) 'Server did not expose the current build identifier.'
    $changelog = Invoke-RestMethod "$base/api/changelog"
    Assert ($changelog.text -ceq [IO.File]::ReadAllText((Join-Path $repo 'CHANGELOG.md'))) 'Bundled changelog does not match the release history.'
    $bundledChangelog = Join-Path $appOutput 'CHANGELOG.md'
    $hiddenChangelog = Join-Path $appOutput 'CHANGELOG-test-backup.md'
    Move-Item -LiteralPath $bundledChangelog -Destination $hiddenChangelog
    try {
        $missingChangelog = Invoke-WebRequest "$base/api/changelog" -SkipHttpErrorCheck
        Assert ($missingChangelog.StatusCode -eq 500) 'Missing changelog did not return HTTP 500.'
        Assert (($missingChangelog.Content | ConvertFrom-Json).error -like '*bundled changelog*') 'Missing changelog did not return a useful error.'
    } finally {
        Move-Item -LiteralPath $hiddenChangelog -Destination $bundledChangelog
    }
    $ui = Invoke-WebRequest "$base/app.js"
    Assert ($ui.Headers['Cache-Control'] -eq 'no-cache') 'Updated UI assets are not revalidated.'

    $outside = Join-Path $work 'outside.pdf'
    Copy-Item $portrait $outside
    $browse = Invoke-RestMethod "$base/api/browse?mode=file"
    Assert ($browse.path -eq $source -and $browse.parent -eq $work) 'File picker did not start in Source Files with parent navigation.'
    $browse = Invoke-RestMethod "$base/api/browse?mode=file&path=$([uri]::EscapeDataString($work))"
    Assert ($browse.files -contains 'outside.pdf') 'File picker could not browse PDFs outside Source Files.'
    $info = Post @{ path = $outside } 'pdfinfo'
    Assert ($info.pages -eq 1) 'Outside-source PDF metadata rejected.'
    $selection = Post @{ path = $outside; allPages = $true } 'page-selection'
    Assert ($selection.selected.Count -eq 1 -and $selection.selected[0] -eq 1) 'Outside-source page selection rejected.'
    $view = Invoke-WebRequest "$base/api/file?path=$([uri]::EscapeDataString($outside))"
    Assert ($view.StatusCode -eq 200 -and $view.Headers['Content-Type'] -like 'application/pdf*') 'Outside-source PDF viewing rejected.'
    foreach ($invalidPath in @($settings, (Join-Path $work 'missing.pdf'))) {
        try { Post @{ path = $invalidPath } 'pdfinfo' | Out-Null; throw 'Expected HTTP 400.' }
        catch { Assert ($_.Exception.Response.StatusCode -eq 400) "Invalid PDF path was not rejected: $_" }
    }
    $extract = Post @{ path = $outside; pages = '1' } 'extract'
    Assert ((Pdf (Join-Path $extract.outputFolder $extract.files[0])).pages.Count -eq 1) 'Outside-source extraction failed.'
    $rotate = Post @{ path = $outside; allPages = $true; angle = 90 } 'rotate'
    $rotatedPdf = Pdf (Join-Path $rotate.outputFolder $rotate.files[0])
    Assert ($rotatedPdf.qpdf[1]["obj:$($rotatedPdf.pages[0].object)"].value['/Rotate'] -eq 90) 'Outside-source rotation failed.'
    $merge = Post @{ files = @($outside, (Join-Path $source 'portrait.pdf')) } 'merge'
    Assert ((Pdf (Join-Path $merge.outputFolder $merge.files[0])).pages.Count -eq 2) 'Outside-source merge failed.'
    $insert = Post @{ file1 = $outside; file2 = $outside; allPages = $true; location = 'end' } 'insert'
    Assert ((Pdf (Join-Path $insert.outputFolder $insert.files[0])).pages.Count -eq 2) 'Outside-source insertion failed.'
    $attachments = Post @{ path = $outside } 'attachments'
    Assert ($attachments.names.Count -eq 0) 'Outside-source attachment listing failed.'

    foreach ($invalidText in @(' ', ('x' * 301), "two`nlines")) {
        try { Batch 'custom' $output @{ customText = $invalidText } | Out-Null; throw 'Expected HTTP 400.' }
        catch { Assert ($_.Exception.Response.StatusCode -eq 400) "Expected custom text rejection: $_" }
    }
    foreach ($method in @('overlay', 'underlay')) {
        $result = Batch 'custom' $output @{ customText = 'Batch watermark'; method = $method }
        Assert ($result.files[0] -eq '3 file(s) processed' -and !$result.warning) "Custom $method failed."
        Assert ($result.logEntries.Count -eq 3 -and $result.logEntries[0] -like '*Custom text: Batch watermark*') 'Custom log missing.'
        foreach ($relative in @('portrait.pdf', 'nested\landscape.pdf', 'two.pdf')) {
            $path = Join-Path $output $relative
            Qpdf @('--check', $path) | Out-Null
            Assert ((Get-Item $path).LastWriteTime -eq $stamp) 'Last Modified date changed.'
            $pdf = Pdf $path
            for ($page = 1; $page -le $pdf.pages.Count; $page++) {
                Assert (@(PageForms $pdf $page).Count -gt 0) "Custom watermark missing on $relative page $page."
            }
        }
        $a4 = @(PageForms (Pdf (Join-Path $output 'portrait.pdf')) 1)[0]['/BBox']
        $wide = @(PageForms (Pdf (Join-Path $output 'nested\landscape.pdf')) 1)[0]['/BBox']
        Assert ($a4[2] -lt $a4[3] -and $wide[2] -gt $wide[3]) 'Custom templates were not sized per file.'
    }

    $qr = @{ qrUrl = 'https://example.com/current'; qrPage = 2; qrPosition = 'bottom-right'; qrSize = 'medium' }
    $qrOutput = (New-Item (Join-Path $work 'qr-output') -ItemType Directory).FullName
    $result = Batch 'qr' $qrOutput $qr
    Assert ($result.files[0] -eq '1 file(s) processed, 2 skipped' -and $result.warning) 'QR missing-page summary is incorrect.'
    Assert ($result.messages.Count -eq 2 -and $result.messages[0] -like '*QR page 2 does not exist*') 'QR skips not reported.'
    Assert ($result.logEntries.Count -eq 1 -and $result.logEntries[0] -like '*QR code: page 2*') 'QR log missing.'
    $pdf = Pdf (Join-Path $qrOutput 'two.pdf')
    Assert (@(PageForms $pdf 1).Count -eq 0 -and @(PageForms $pdf 2).Count -gt 0) 'QR was not restricted to page 2.'
    Assert (!(Test-Path (Join-Path $qrOutput 'portrait.pdf'))) 'Skipped PDF was written.'
    Assert ((Get-Item (Join-Path $qrOutput 'two.pdf')).LastWriteTime -eq $stamp) 'QR Last Modified date changed.'
    $box = @(PageForms $pdf 2)[0]['/BBox']
    Assert ($box[2] -gt $box[3]) 'QR template did not use the selected landscape page.'
    Qpdf @('--check', (Join-Path $qrOutput 'two.pdf')) | Out-Null

    $firstPageQr = $qr.Clone()
    $firstPageQr.qrPage = 1
    $allQr = Batch 'qr' $qrOutput $firstPageQr
    Assert ($allQr.files[0] -eq '3 file(s) processed' -and !$allQr.warning) 'QR was not applied to each PDF.'
    $a4 = @(PageForms (Pdf (Join-Path $qrOutput 'portrait.pdf')) 1)[0]['/BBox']
    $wide = @(PageForms (Pdf (Join-Path $qrOutput 'nested\landscape.pdf')) 1)[0]['/BBox']
    Assert ($a4[2] -lt $a4[3] -and $wide[2] -gt $wide[3]) 'QR templates were not sized per file.'

    foreach ($invalid in @(@{ qrUrl = 'file:///C:/bad' }, @{ qrPage = 0 }, @{ qrPosition = 'invalid' }, @{ qrSize = 'invalid' })) {
        $bad = $qr.Clone()
        foreach ($key in $invalid.Keys) { $bad[$key] = $invalid[$key] }
        Reject $bad
    }
    $renamed = Batch 'draft' $output @{ rename = $true; renameMode = 'prefix'; renameText = 'marked' }
    Assert ($renamed.files[0] -eq '3 file(s) processed' -and (Test-Path (Join-Path $output 'marked_portrait.pdf'))) 'Standard watermark/rename regression.'
    $over = Batch 'qr' $output ($qr + @{ overwrite = $true })
    Assert ($over.files[0] -eq '1 file(s) processed, 2 skipped') 'QR overwrite failed.'
    Assert (@(PageForms (Pdf (Join-Path $source 'two.pdf')) 2).Count -gt 0) 'QR overwrite did not change the PDF.'
    Assert ((Get-Item (Join-Path $source 'two.pdf')).LastWriteTime -eq $stamp) 'Overwrite Last Modified date changed.'
    $counters = (Invoke-RestMethod "$base/api/settings").counters
    Assert ([int]$counters.multifilewatermark -eq 3 -and [int]$counters.multifileqr -eq 3) 'Watermark and QR job counters were not kept separate.'
    $saved = Get-Content $settings -Raw | ConvertFrom-Json
    Assert ($saved.multifilewatermark -eq '00003' -and $saved.multifileqr -eq '00003') 'Counters were not persisted.'

    foreach ($mark in @('draft', 'custom', 'qr')) {
        $body = $qr.Clone()
        $body.path = $outside
        $body.mark = $mark; $body.method = 'overlay'; $body.customText = 'Single-file regression'; $body.qrPage = 1
        $single = Post $body 'watermark'
        Assert (!$single.warning -and $single.files.Count -eq 1) "Single-file $mark regression."
        Qpdf @('--check', (Join-Path $single.outputFolder $single.files[0])) | Out-Null
    }
    $insert = Batch 'qr' $output @{ action = 'insert'; source = $outside; location = 'end' }
    Assert ($insert.files[0] -eq '3 file(s) processed') 'Multi-file insertion regression.'
    Assert ((Pdf (Join-Path $output 'two.pdf')).pages.Count -eq 3) 'Multi-file insertion did not add the page.'
    $counters = (Invoke-RestMethod "$base/api/settings").counters
    Assert ([int]$counters.multifileinsert -eq 1 -and [int]$counters.multifileqr -eq 3) 'Insertion changed the QR counter.'
    Assert (@(Get-ChildItem $temp -Filter 'pdftool-custom-watermark-*.pdf').Count -eq 0) 'Temporary templates were not removed.'
    Write-Host 'PASS: clean duplicate launches preserving staged files, parent-folder browsing, outside-source PDFs across operations, custom overlay/underlay, per-file sizing, QR page targeting/skips, validation, recursive copies, renaming, overwrite, dates and persisted counters.'
}
finally {
    if ($server -and !$server.HasExited) { Stop-Process -Id $server.Id; $server.WaitForExit() }
    if (Test-Path $work) { Remove-Item -LiteralPath $work -Recurse -Force }
}
