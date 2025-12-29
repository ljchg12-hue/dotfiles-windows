# Claude Code CLI Dotfiles Setup Script for Windows
# Version: 2.4 Windows Edition
# Updated: 2025-12-29

Write-Host "=== Claude Code CLI Dotfiles Setup (Windows) ===" -ForegroundColor Green
Write-Host ""

# Directories
$DOTFILES_DIR = $PSScriptRoot
$CLAUDE_DIR = "$env:USERPROFILE\.claude"
$MCP_FILE = "$env:USERPROFILE\.mcp.json"
$AI_CLI_DIR = "$env:USERPROFILE\.local\bin\ai-cli"

Write-Host "Detected OS: Windows" -ForegroundColor Green
Write-Host "Home Directory: $env:USERPROFILE" -ForegroundColor Cyan
Write-Host ""

# Create .claude directory if not exists
if (-not (Test-Path $CLAUDE_DIR)) {
    Write-Host "Creating $CLAUDE_DIR..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $CLAUDE_DIR -Force | Out-Null
}

# Create subdirectories
Write-Host "Creating subdirectories..." -ForegroundColor Green
New-Item -ItemType Directory -Path "$CLAUDE_DIR\agents" -Force | Out-Null
New-Item -ItemType Directory -Path "$CLAUDE_DIR\hooks" -Force | Out-Null
New-Item -ItemType Directory -Path "$CLAUDE_DIR\scripts" -Force | Out-Null
New-Item -ItemType Directory -Path "$CLAUDE_DIR\forensics" -Force | Out-Null

# Install configuration files
Write-Host "Installing configuration files..." -ForegroundColor Green

# CLAUDE.md
if (Test-Path "$DOTFILES_DIR\claude\CLAUDE.md") {
    Write-Host "  -> CLAUDE.md" -ForegroundColor Cyan
    Copy-Item "$DOTFILES_DIR\claude\CLAUDE.md" "$CLAUDE_DIR\CLAUDE.md" -Force
}

# Other markdown files
$mdFiles = @("PERMISSIONS.md", "REPORTING_TEMPLATE.md", "SKILLS.md",
              "SLASH_COMMANDS.md", "VALIDATION_PROTOCOL.md", "WORKFLOW_CHECKLIST.md")
foreach ($file in $mdFiles) {
    if (Test-Path "$DOTFILES_DIR\claude\$file") {
        Write-Host "  -> $file" -ForegroundColor Cyan
        Copy-Item "$DOTFILES_DIR\claude\$file" "$CLAUDE_DIR\$file" -Force
    }
}

# Agents
if (Test-Path "$DOTFILES_DIR\claude\agents") {
    Write-Host "  -> agents/" -ForegroundColor Cyan
    Copy-Item "$DOTFILES_DIR\claude\agents\*" "$CLAUDE_DIR\agents\" -Force -Recurse
}

# Hooks
if (Test-Path "$DOTFILES_DIR\claude\hooks") {
    Write-Host "  -> hooks/" -ForegroundColor Cyan
    Copy-Item "$DOTFILES_DIR\claude\hooks\*" "$CLAUDE_DIR\hooks\" -Force -Recurse
}

# Scripts
if (Test-Path "$DOTFILES_DIR\claude\scripts") {
    Write-Host "  -> scripts/" -ForegroundColor Cyan
    Copy-Item "$DOTFILES_DIR\claude\scripts\*" "$CLAUDE_DIR\scripts\" -Force -Recurse
}

# Forensics
if (Test-Path "$DOTFILES_DIR\claude\forensics") {
    Write-Host "  -> forensics/" -ForegroundColor Cyan
    Copy-Item "$DOTFILES_DIR\claude\forensics\*" "$CLAUDE_DIR\forensics\" -Force -Recurse
}

# AI CLI Rules
if (Test-Path "$DOTFILES_DIR\ai-cli\AI_CLI_RULES.md") {
    Write-Host "  -> AI CLI Rules" -ForegroundColor Cyan
    New-Item -ItemType Directory -Path $AI_CLI_DIR -Force | Out-Null
    Copy-Item "$DOTFILES_DIR\ai-cli\AI_CLI_RULES.md" "$AI_CLI_DIR\AI_CLI_RULES.md" -Force
}

# MCP template
if (Test-Path "$DOTFILES_DIR\mcp.template.json") {
    if (-not (Test-Path $MCP_FILE)) {
        Write-Host "Creating MCP config from template..." -ForegroundColor Yellow
        Copy-Item "$DOTFILES_DIR\mcp.template.json" $MCP_FILE -Force
        Write-Host "WARNING: Please edit $MCP_FILE and update paths!" -ForegroundColor Red
    } else {
        Write-Host "MCP config already exists, skipping..." -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "Setup complete!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Edit $MCP_FILE and update absolute paths" -ForegroundColor White
Write-Host "  2. Review $CLAUDE_DIR\CLAUDE.md for configuration" -ForegroundColor White
Write-Host "  3. Install GitHub CLI if not already: winget install --id GitHub.cli" -ForegroundColor White
Write-Host "  4. Test with: claude --version" -ForegroundColor White
Write-Host ""
Write-Host "Happy coding! " -ForegroundColor Green -NoNewline
Write-Host "🚀" -ForegroundColor Yellow
