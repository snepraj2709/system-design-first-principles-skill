$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

try {
    $RepoRoot = (git -C $ScriptDir rev-parse --show-toplevel 2>$null).Trim()
    if (-not $RepoRoot) {
        $RepoRoot = $ScriptDir
    }
}
catch {
    $RepoRoot = $ScriptDir
}

$SourceDir = Join-Path $RepoRoot "skills\system-design-first-principles"

if (-not (Test-Path -Path $SourceDir -PathType Container)) {
    Write-Error "Could not find skill source directory: $SourceDir"
    exit 1
}

function Install-Skill {
    param(
        [Parameter(Mandatory = $true)]
        [string]$TargetRoot
    )

    $TargetDir = Join-Path $TargetRoot "system-design-first-principles"

    New-Item -ItemType Directory -Path $TargetRoot -Force | Out-Null

    if (Test-Path -Path $TargetDir) {
        Remove-Item -Path $TargetDir -Recurse -Force
    }

    Copy-Item -Path $SourceDir -Destination $TargetDir -Recurse
}

Install-Skill -TargetRoot (Join-Path $HOME ".agents\skills")
Install-Skill -TargetRoot (Join-Path $HOME ".claude\skills")

Write-Host "Installed system-design-first-principles skill successfully."
Write-Host ""
Write-Host "Installed to:"
Write-Host "  $HOME\.agents\skills\system-design-first-principles"
Write-Host "  $HOME\.claude\skills\system-design-first-principles"
Write-Host ""
Write-Host "Usage examples:"
Write-Host "  Use the system-design-first-principles skill to design a URL shortener."
Write-Host "  Use the system-design-first-principles skill to review this architecture: React frontend, Node.js backend, PostgreSQL database, Redis cache, BullMQ workers."
Write-Host "  Use the system-design-first-principles skill to inspect this repository and build a production-ready MVP."
