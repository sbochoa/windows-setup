# Install script for claude.md
# Copies claude.global.md to ~/.claude/CLAUDE.md

$sourcePath = Join-Path $PSScriptRoot "CLAUDE.global.md"
$destFolder = Join-Path $env:USERPROFILE ".claude"
$destPath = Join-Path $destFolder "CLAUDE.md"

# Create .claude folder if it doesn't exist
if (-not (Test-Path $destFolder)) {
    New-Item -ItemType Directory -Path $destFolder -Force | Out-Null
    Write-Host "Created directory: $destFolder"
}

# Copy the file (will replace if exists)
Copy-Item -Path $sourcePath -Destination $destPath -Force
Write-Host "Copied CLAUDE.global.md to $destPath"