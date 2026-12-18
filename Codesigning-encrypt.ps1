param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Application', 'Installer', 'Uninstaller')]
    [string]$Target,

    [string]$ReleaseRoot,

    [string]$FilePath
)

$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSHOME 'Modules\Microsoft.PowerShell.Security\Microsoft.PowerShell.Security.psd1')
if (-not $ReleaseRoot) {
    $ReleaseRoot = Join-Path $PSScriptRoot 'dist'
}
if ($Target -eq 'Uninstaller' -and [string]::IsNullOrWhiteSpace($FilePath)) {
    throw 'The uninstaller path must be provided with -FilePath.'
}
if ($Target -ne 'Uninstaller' -and $FilePath) {
    throw '-FilePath is only supported for the Uninstaller target.'
}
$file = switch ($Target) {
    'Application' { Join-Path $ReleaseRoot 'PdfTool\PdfTool.App.exe' }
    'Installer' { Join-Path $ReleaseRoot 'PDFTool-Setup.exe' }
    'Uninstaller' { $FilePath }
}

$certificate = Get-Item -LiteralPath 'Cert:\CurrentUser\My\78CAA3F4418E5D57FB1136321B4F8279A1824CEA'
if (-not $certificate.HasPrivateKey) {
    throw 'The code-signing certificate has no accessible private key.'
}

$signature = Set-AuthenticodeSignature -FilePath $file -Certificate $certificate -HashAlgorithm SHA256 -TimestampServer 'http://timestamp.digicert.com'
if ($signature.Status -ne 'Valid' -or -not $signature.TimeStamperCertificate) {
    throw "Signing failed for ${file}: $($signature.StatusMessage)"
}

Write-Host "Signed $file"
