<#
.SYNOPSIS
    Genereert of controleert claude-skill/tldr/SKILL.md en claude-skill/tldr.zip vanuit rules/AGENTS.md.
#>
[CmdletBinding()]
param(
    [switch]$Check
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$rootDir = Split-Path -Parent $PSScriptRoot
$rulesPath = Join-Path $rootDir 'rules\AGENTS.md'
$claudeCodeSkillPath = Join-Path $rootDir 'claude-skill\tldr\SKILL.md'
$claudeZipPath = Join-Path $rootDir 'claude-skill\tldr.zip'

$utf8 = [System.Text.UTF8Encoding]::new($false)

function Test-ByteArrayEqual {
    param(
        [byte[]]$Left,
        [byte[]]$Right
    )
    if ($null -eq $Left -or $null -eq $Right -or $Left.Length -ne $Right.Length) {
        return $false
    }
    for ($i = 0; $i -lt $Left.Length; $i++) {
        if ($Left[$i] -ne $Right[$i]) {
            return $false
        }
    }
    return $true
}

$rawRules = [System.IO.File]::ReadAllText($rulesPath, $utf8)
$body = ($rawRules -replace "`r`n", "`n").TrimEnd() + "`n"

$codeFrontmatter = @(
    '---'
    'name: tldr'
    "description: Brief, direct, scannable replies in the user's language with zero filler."
    'disable-model-invocation: true'
    '---'
) -join "`n"

$aiFrontmatter = @(
    '---'
    'name: tldr'
    "description: Brief, direct, scannable replies in the user's language with zero filler. Apply by default unless overridden."
    '---'
) -join "`n"

$expectedCodeBytes = $utf8.GetBytes("$codeFrontmatter`n`n$body")
$expectedAiBytes = $utf8.GetBytes("$aiFrontmatter`n`n$body")

if ($Check) {
    $ok = $true

    if (-not (Test-Path $claudeCodeSkillPath)) {
        Write-Error "Ontbreekt: claude-skill/tldr/SKILL.md" -ErrorAction Continue
        $ok = $false
    } else {
        $actualCodeBytes = [System.IO.File]::ReadAllBytes($claudeCodeSkillPath)
        if (-not (Test-ByteArrayEqual -Left $actualCodeBytes -Right $expectedCodeBytes)) {
            Write-Error "Niet synchroon: claude-skill/tldr/SKILL.md" -ErrorAction Continue
            $ok = $false
        }
    }

    if (-not (Test-Path $claudeZipPath)) {
        Write-Error "Ontbreekt: claude-skill/tldr.zip" -ErrorAction Continue
        $ok = $false
    } else {
        $zip = [System.IO.Compression.ZipFile]::OpenRead($claudeZipPath)
        try {
            if ($zip.Entries.Count -ne 1 -or $zip.Entries[0].FullName -cne 'tldr/SKILL.md') {
                Write-Error "Ongeldige zipstructuur in claude-skill/tldr.zip (verwacht precies 'tldr/SKILL.md')." -ErrorAction Continue
                $ok = $false
            } else {
                $stream = $zip.Entries[0].Open()
                $ms = [System.IO.MemoryStream]::new()
                try {
                    $stream.CopyTo($ms)
                    $actualAiBytes = $ms.ToArray()
                } finally {
                    $ms.Dispose()
                    $stream.Dispose()
                }
                if (-not (Test-ByteArrayEqual -Left $actualAiBytes -Right $expectedAiBytes)) {
                    Write-Error "Niet synchroon: tldr/SKILL.md in claude-skill/tldr.zip" -ErrorAction Continue
                    $ok = $false
                }
            }
        } finally {
            $zip.Dispose()
        }
    }

    if (-not $ok) {
        exit 1
    }

    Write-Output 'OK: Claude-skillbestanden zijn synchroon met rules/AGENTS.md.'
    exit 0
}

$skillDir = Split-Path -Parent $claudeCodeSkillPath
if (-not (Test-Path $skillDir)) {
    New-Item -ItemType Directory -Path $skillDir -Force | Out-Null
}
[System.IO.File]::WriteAllBytes($claudeCodeSkillPath, $expectedCodeBytes)

if (Test-Path $claudeZipPath) {
    Remove-Item -Path $claudeZipPath -Force
}

$zip = [System.IO.Compression.ZipFile]::Open($claudeZipPath, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    $entry = $zip.CreateEntry('tldr/SKILL.md', [System.IO.Compression.CompressionLevel]::Optimal)
    $entryStream = $entry.Open()
    try {
        $entryStream.Write($expectedAiBytes, 0, $expectedAiBytes.Length)
    } finally {
        $entryStream.Dispose()
    }
} finally {
    $zip.Dispose()
}

Write-Output 'Gesynchroniseerd: claude-skill/tldr/SKILL.md en claude-skill/tldr.zip vanuit rules/AGENTS.md.'
