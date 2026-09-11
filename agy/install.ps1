# PowerShell installer for Antigravity (AGY) on Windows 11
$ErrorActionPreference = "Stop"

$repoRoot = (Get-Item $PSScriptRoot).Parent.FullName
$skillSource = Join-Path $repoRoot "skills"
$geminiDir = Join-Path $env:USERPROFILE ".gemini"
$configDir = Join-Path $geminiDir "config"
$skillsDir = Join-Path $geminiDir "skills"

Write-Host "=== Installing Antigravity (AGY) Setup for Windows 11 ===" -ForegroundColor Cyan

# Create directories
New-Item -ItemType Directory -Force -Path $configDir, $skillsDir | Out-Null

# Copy skills
Write-Host "Copying skills to $skillsDir..."
Copy-Item -Recurse -Force "$skillSource\*" "$skillsDir\"

# Copy configuration
if (-not (Test-Path (Join-Path $configDir "mcp_config.json"))) {
    Copy-Item -Force (Join-Path $repoRoot "agy\mcp_config.json") (Join-Path $configDir "mcp_config.json")
    Write-Host "  -> Created mcp_config.json"
}

Copy-Item -Force (Join-Path $repoRoot "agy\skills.json") (Join-Path $configDir "skills.json")
Copy-Item -Force (Join-Path $repoRoot "agy\GEMINI.md") (Join-Path $configDir "GEMINI.md")
Copy-Item -Force (Join-Path $repoRoot "agy\GEMINI.md") (Join-Path $configDir "AGENTS.md")
Copy-Item -Force (Join-Path $repoRoot "agy\hooks.json") (Join-Path $configDir "hooks.json")

Write-Host "=== Installation Complete ===" -ForegroundColor Green
