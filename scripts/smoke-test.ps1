$ErrorActionPreference = 'Stop'
$checkout = (Resolve-Path -LiteralPath (Split-Path -Parent $PSScriptRoot)).Path
$failures = 0

function Test-SamePath {
    param([string]$First, [string]$Second)

    if ([string]::IsNullOrWhiteSpace($First)) { return $false }
    return [string]::Equals(
        [IO.Path]::GetFullPath($First).TrimEnd('\'),
        [IO.Path]::GetFullPath($Second).TrimEnd('\'),
        [StringComparison]::OrdinalIgnoreCase
    )
}

function Assert-Check {
    param([string]$Name, [bool]$Passed)

    if ($Passed) {
        Write-Host "PASS $Name"
        return
    }

    Write-Host "FAIL $Name"
    $script:failures++
}

Assert-Check 'agent-config checkout' (
    (Test-Path -LiteralPath (Join-Path $checkout 'AGENTS.md')) -and
    (Test-Path -LiteralPath (Join-Path $checkout 'README.md')) -and
    (Test-Path -LiteralPath (Join-Path $checkout 'skills')) -and
    (Test-Path -LiteralPath (Join-Path $checkout '.github\agents'))
)

$savedDirs = [Environment]::GetEnvironmentVariable('COPILOT_CUSTOM_INSTRUCTIONS_DIRS', 'User')
Assert-Check 'saved instruction directory' (@($savedDirs -split ',' | Where-Object { Test-SamePath $_ $checkout }).Count -eq 1)

$settingsPath = Join-Path $HOME '.copilot\settings.json'
$settings = if (Test-Path -LiteralPath $settingsPath) {
    Get-Content -LiteralPath $settingsPath -Raw | ConvertFrom-Json
} else {
    $null
}
Assert-Check 'assisted permissions' ($null -ne $settings -and $settings.defaultPermissionMode -eq 'assisted')
$skillsPath = Join-Path $checkout 'skills'
Assert-Check 'registered skills directory' (
    $null -ne $settings -and
    @($settings.skillDirectories | Where-Object { Test-SamePath $_ $skillsPath }).Count -eq 1
)

$profilePath = $PROFILE.CurrentUserCurrentHost
$profileText = if (Test-Path -LiteralPath $profilePath) {
    Get-Content -LiteralPath $profilePath -Raw
} else {
    ''
}
Assert-Check 'PowerShell copilot wrapper (static)' (
    $profileText -match 'function\s+(?:global:)?copilot\b' -and
    $profileText -match '--add-dir' -and
    $profileText -match '\$args\b'
)

$claudePath = Join-Path $HOME '.claude\CLAUDE.md'
$claudeText = if (Test-Path -LiteralPath $claudePath) {
    Get-Content -LiteralPath $claudePath -Raw
} else {
    ''
}
$claudeReferences = [regex]::Matches($claudeText, '@(?<path>[^\r\n"''@]+?AGENTS\.md)')
$claudePointerFound = $false
foreach ($reference in $claudeReferences) {
    $target = $reference.Groups['path'].Value.Trim()
    if (-not [IO.Path]::IsPathRooted($target)) {
        $target = Join-Path (Split-Path -Parent $claudePath) $target
    }
    if (Test-SamePath $target (Join-Path $checkout 'AGENTS.md')) {
        $claudePointerFound = $true
    }
}
Assert-Check 'Claude Code pointer (static)' (
    $claudePointerFound
)

$agentFiles = @(Get-ChildItem -LiteralPath (Join-Path $checkout '.github\agents') -Filter '*.agent.md' -File)
Assert-Check 'custom agent definitions (static)' ($agentFiles.Count -gt 0)

$copilot = Get-Command copilot -ErrorAction SilentlyContinue
if ($null -eq $copilot) {
    Assert-Check 'Copilot CLI available' $false
} else {
    $probe = Join-Path ([IO.Path]::GetTempPath()) ('agent-config-smoke-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $probe | Out-Null
    $previousDirs = $env:COPILOT_CUSTOM_INSTRUCTIONS_DIRS
    try {
        $env:COPILOT_CUSTOM_INSTRUCTIONS_DIRS = $savedDirs
        Push-Location $probe
        try {
            & git init -q
            if ($LASTEXITCODE -ne 0) { throw 'Could not create disposable Git repository.' }

            $instructionJson = & copilot instruction list --json | Out-String
            if ($LASTEXITCODE -ne 0) { throw 'copilot instruction list failed.' }
            $instructions = ConvertFrom-Json -InputObject $instructionJson
            Assert-Check 'cross-project instruction discovery' (
                @($instructions | Where-Object { $_.type -eq 'nested-agents' }).Count -gt 0
            )

            $skillJson = & copilot skill list --json | Out-String
            if ($LASTEXITCODE -ne 0) { throw 'copilot skill list failed.' }
            $skills = ConvertFrom-Json -InputObject $skillJson
            $skillFiles = @(Get-ChildItem -LiteralPath $skillsPath -Filter 'SKILL.md' -Recurse -File)
            Assert-Check 'skill definitions' ($skillFiles.Count -gt 0)
            foreach ($file in $skillFiles) {
                $directory = $file.DirectoryName
                $name = $file.Directory.Name
                Assert-Check "cross-project skill $name" (
                    @($skills | Where-Object { $_.enabled -and $_.name -eq $name -and (Test-SamePath $_.path $directory) }).Count -eq 1
                )
            }
        } finally {
            Pop-Location
        }
    } finally {
        $env:COPILOT_CUSTOM_INSTRUCTIONS_DIRS = $previousDirs
        Remove-Item -LiteralPath $probe -Recurse -Force
    }
}

Write-Host 'Live /agent discovery and Claude Code loading require separate interactive sessions.'
if ($failures -gt 0) { exit 1 }
Write-Host 'Smoke checks passed.'
