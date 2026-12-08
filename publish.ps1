# Copy the game into the website's static folder.
# The site repo is expected next to this one:  ..\dmishin.github.io
# Usage:  powershell -ExecutionPolicy Bypass -File publish.ps1

$ErrorActionPreference = "Stop"

$site   = Join-Path $PSScriptRoot "..\dmishin.github.io"
$target = Join-Path $site "static\vibeware\hilbert-pong"
$files  = @("index.html", "help.html")

if (-not (Test-Path $site)) {
    Write-Error "Site repo not found at $site"
}

New-Item -ItemType Directory -Force -Path $target | Out-Null
foreach ($f in $files) {
    Copy-Item -Path (Join-Path $PSScriptRoot $f) -Destination $target -Force
    Write-Host "copied $f"
}
Write-Host "Published to $((Resolve-Path $target).Path)"
