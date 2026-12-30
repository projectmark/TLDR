<#
.SYNOPSIS
    Installeert of synchroniseert de TL;DR Antigravity-plugin naar %USERPROFILE%\.gemini\config\plugins\tldr.
#>
[CmdletBinding()]
param(
    [string]$DestinationDir = (Join-Path $env:USERPROFILE '.gemini\config\plugins\tldr')
)

$ErrorActionPreference = 'Stop'
$sourceRoot = Split-Path -Parent $PSScriptRoot

$manifestPath = Join-Path $sourceRoot 'plugin.json'
if (-not (Test-Path $manifestPath)) {
    throw "plugin.json niet gevonden in $sourceRoot"
}

$manifest = Get-Content -Raw -Encoding UTF8 $manifestPath | ConvertFrom-Json
if ([string]::IsNullOrWhiteSpace($manifest.name)) {
    throw "plugin.json mist een geldig 'name'-veld."
}

$includeItems = @(
    'plugin.json',
    'README.md',
    'README.en.md',
    'LICENSE',
    'assets',
    'rules'
)

New-Item -ItemType Directory -Path $DestinationDir -Force | Out-Null

foreach ($item in $includeItems) {
    $src = Join-Path $sourceRoot $item
    $dst = Join-Path $DestinationDir $item
    if (-not (Test-Path $src)) {
        continue
    }

    if (Test-Path $src -PathType Container) {
        New-Item -ItemType Directory -Path $dst -Force | Out-Null
        $null = robocopy $src $dst /MIR /NFL /NDL /NJH /NJS /NP /R:2 /W:1
        if ($LASTEXITCODE -ge 8) {
            throw "Robocopy-fout ($LASTEXITCODE) bij synchroniseren van '$item'."
        }
    } else {
        Copy-Item -Path $src -Destination $dst -Force
    }
}

Get-ChildItem -Path $DestinationDir -Force | Where-Object { $includeItems -notcontains $_.Name } | ForEach-Object {
    Remove-Item -Path $_.FullName -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host "Antigravity-plugin '$($manifest.displayName)' ($($manifest.version)) geïnstalleerd in:" -ForegroundColor Green
Write-Host "  $DestinationDir" -ForegroundColor Cyan
Write-Host "Tip: open Customizations/Plugins in Antigravity of herstart de app als de plugin nog niet zichtbaar is." -ForegroundColor Gray
