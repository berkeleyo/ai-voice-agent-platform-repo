<#
.SYNOPSIS
Package and publish a zip-based deployment (placeholder).

.DESCRIPTION
This script is intentionally redacted and uses placeholders only.
Adapt it to your deployment target (Azure Functions / similar).

REQUIREMENTS
- PowerShell 7+ recommended on macOS
- Azure CLI authenticated (if using Azure)

NOTES
- Do not embed secrets. Use environment variables or a secret store.
#>

param(
  [Parameter(Mandatory=$false)]
  [string]$SourcePath = (Resolve-Path "..\..").Path,

  [Parameter(Mandatory=$false)]
  [string]$OutZip = "package.zip",

  [Parameter(Mandatory=$false)]
  [string]$RuntimeBaseUrl = "https://example.com",

  [Parameter(Mandatory=$false)]
  [string]$PublishMode = "dryrun" # dryrun | publish
)

$ErrorActionPreference = "Stop"

Write-Host "== Packaging =="

$zipPath = Join-Path (Get-Location) $OutZip
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }

# Example: zip repo contents excluding junk
$exclude = @(".git", "node_modules", "dist", "build", ".env", ".DS_Store")
$items = Get-ChildItem -Path $SourcePath -Recurse -File | Where-Object {
  $p = $_.FullName
  -not ($exclude | ForEach-Object { $p -match [regex]::Escape($_) } | Where-Object { $_ } | Measure-Object).Count
}

# Use .NET ZipFile
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::Open($zipPath, "Create")
try {
  foreach ($f in $items) {
    $rel = $f.FullName.Substring($SourcePath.Length).TrimStart("\","/")
    [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $f.FullName, $rel) | Out-Null
  }
} finally {
  $zip.Dispose()
}

Write-Host "Created: $zipPath"

if ($PublishMode -eq "dryrun") {
  Write-Host "Dry run only. No publish performed."
  exit 0
}

Write-Host "== Publish (placeholder) =="
Write-Host "Publish step intentionally omitted."
Write-Host "Example would: upload zip -> set runtime to package URI -> restart -> validate."
