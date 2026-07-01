# caveman-compact installer (Windows / PowerShell).
# Installs the skill for BOTH Claude and Codex:
#   Claude Code : ~\.claude\skills\caveman-compact\SKILL.md   (skill)
#   Codex       : ~\.codex\prompts\caveman-compact.md         (/caveman-compact prompt)
#
# Run locally from a clone:   powershell -File install.ps1
# One-liner (remote):         irm https://raw.githubusercontent.com/asidko/caveman-compact/main/install.ps1 | iex
$ErrorActionPreference = "Stop"

$raw = "https://raw.githubusercontent.com/asidko/caveman-compact/main"

# Resolve the skill body: local clone first, else download to a temp file.
$tmp = New-TemporaryFile
$localSkill = Join-Path $PSScriptRoot "skills\caveman-compact\SKILL.md"
if (Test-Path $localSkill) {
  Copy-Item $localSkill $tmp -Force
} else {
  Invoke-WebRequest -Uri "$raw/skills/caveman-compact/SKILL.md" -OutFile $tmp
}

# --- Claude Code ---
$claudeDir = Join-Path $HOME ".claude\skills\caveman-compact"
New-Item -ItemType Directory -Force -Path $claudeDir | Out-Null
Copy-Item $tmp (Join-Path $claudeDir "SKILL.md") -Force
Write-Host "Claude: $claudeDir\SKILL.md"

# --- Codex ---
$codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME ".codex" }
$codexPrompts = Join-Path $codexHome "prompts"
New-Item -ItemType Directory -Force -Path $codexPrompts | Out-Null
Copy-Item $tmp (Join-Path $codexPrompts "caveman-compact.md") -Force
Write-Host "Codex:  $codexPrompts\caveman-compact.md"

Remove-Item $tmp -Force
Write-Host "Use it with:  /caveman-compact <text or filepath>"
