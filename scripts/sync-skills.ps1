<#
.SYNOPSIS
    Genereert of controleert claude-skill/tldr/SKILL.md vanuit rules/AGENTS.md, en claude-skill/tldr.zip plus de README-kopieerblokken vanuit gemini-skill/tldr/SKILL.md.
#>
[CmdletBinding()]
param(
    [switch]$Check
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$rootDir = Split-Path -Parent $PSScriptRoot
$rulesPath = [System.IO.Path]::Combine($rootDir, 'rules', 'AGENTS.md')
$geminiSkillPath = [System.IO.Path]::Combine($rootDir, 'gemini-skill', 'tldr', 'SKILL.md')
$claudeCodeSkillPath = [System.IO.Path]::Combine($rootDir, 'claude-skill', 'tldr', 'SKILL.md')
$claudeZipPath = [System.IO.Path]::Combine($rootDir, 'claude-skill', 'tldr.zip')
$readmeFiles = @('README.md', 'README.en.md')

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

$rawGemini = [System.IO.File]::ReadAllText($geminiSkillPath, $utf8)
$geminiBody = ($rawGemini -replace "`r`n", "`n").TrimEnd() + "`n"
$geminiBlock = $geminiBody.TrimEnd("`n")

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
    "description: Produce brief, direct, scannable responses in the user's language with no filler or preamble. Always use unless specified not to."
    '---'
) -join "`n"

$expectedCodeContent = "$codeFrontmatter`n`n$body"
$expectedAiContent = "$aiFrontmatter`n`n$geminiBody"

$expectedCodeBytes = $utf8.GetBytes($expectedCodeContent)
$expectedAiBytes = $utf8.GetBytes($expectedAiContent)

$expectedReadmeBlocks = @(
    @{ Label = 'universele basisinstructie (gemini-skill/tldr/SKILL.md)'; Content = $geminiBlock },
    @{ Label = 'Claude Skill (tldr/SKILL.md)'; Content = $expectedAiContent.TrimEnd("`n") },
    @{ Label = 'Gemini Skill (gemini-skill/tldr/SKILL.md)'; Content = $geminiBlock }
)
$markdownBlockRegex = [regex]'(?ms)^```markdown\n(.*?)\n```$'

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

    foreach ($readmeName in $readmeFiles) {
        $readmePath = [System.IO.Path]::Combine($rootDir, $readmeName)
        if (-not (Test-Path $readmePath)) {
            Write-Error "Ontbreekt: $readmeName" -ErrorAction Continue
            $ok = $false
            continue
        }

        $rawReadme = [System.IO.File]::ReadAllText($readmePath, $utf8)
        $normalizedReadme = $rawReadme -replace "`r`n", "`n"
        $blockMatches = $markdownBlockRegex.Matches($normalizedReadme)

        if ($blockMatches.Count -ne $expectedReadmeBlocks.Count) {
            Write-Error "Ongeldig aantal markdown-blokken in $readmeName (gevonden: $($blockMatches.Count), verwacht: $($expectedReadmeBlocks.Count))." -ErrorAction Continue
            $ok = $false
            continue
        }

        for ($i = 0; $i -lt $expectedReadmeBlocks.Count; $i++) {
            $actualBlock = $blockMatches[$i].Groups[1].Value
            $expectedBlock = $expectedReadmeBlocks[$i].Content
            if ($actualBlock -cne $expectedBlock) {
                Write-Error "Niet synchroon: $readmeName blok $($i + 1) ($($expectedReadmeBlocks[$i].Label))" -ErrorAction Continue
                $ok = $false
            }
        }
    }

    if (-not $ok) {
        exit 1
    }

    Write-Output 'OK: Claude-skillbestanden en README-kopieerblokken zijn synchroon.'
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

foreach ($readmeName in $readmeFiles) {
    $readmePath = [System.IO.Path]::Combine($rootDir, $readmeName)
    $rawReadme = [System.IO.File]::ReadAllText($readmePath, $utf8)
    $usesCrlf = $rawReadme.Contains("`r`n")
    $normalizedReadme = $rawReadme -replace "`r`n", "`n"
    $blockMatches = $markdownBlockRegex.Matches($normalizedReadme)

    if ($blockMatches.Count -ne $expectedReadmeBlocks.Count) {
        throw "Ongeldig aantal markdown-blokken in $readmeName (gevonden: $($blockMatches.Count), verwacht: $($expectedReadmeBlocks.Count))."
    }

    $updatedReadme = $normalizedReadme
    for ($i = $expectedReadmeBlocks.Count - 1; $i -ge 0; $i--) {
        $contentGroup = $blockMatches[$i].Groups[1]
        $updatedReadme = $updatedReadme.Substring(0, $contentGroup.Index) + $expectedReadmeBlocks[$i].Content + $updatedReadme.Substring($contentGroup.Index + $contentGroup.Length)
    }

    if ($usesCrlf) {
        $updatedReadme = $updatedReadme -replace "`n", "`r`n"
    }

    [System.IO.File]::WriteAllText($readmePath, $updatedReadme, $utf8)
}

Write-Output 'Gesynchroniseerd: claude-skill/tldr/SKILL.md, claude-skill/tldr.zip en README-kopieerblokken.'
