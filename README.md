# Claude Code CLI Dotfiles - Windows Edition

> Personal configuration for Claude Code CLI on Windows with multi-AI orchestration

**🪟 Windows 전용 버전** - Linux/macOS 버전은 [dotfiles](https://github.com/ljchg12-hue/dotfiles) 참조

## 🚀 Quick Start

### Prerequisites

- **Windows 10/11**
- **Claude Code CLI** installed
- **Git for Windows** (MinGW/Git Bash)
- **GitHub CLI** (`gh`) - Auto-install via setup
- **Node.js & npm** (for MCP servers)
- **Python 3.x** (for validation scripts)
- **PowerShell 5.1+** (built-in on Windows)

### Installation

#### Option 1: PowerShell (Recommended)

```powershell
# Clone this repository
git clone https://github.com/ljchg12-hue/dotfiles-windows.git $env:USERPROFILE\dotfiles-windows

# Run setup script
cd $env:USERPROFILE\dotfiles-windows
.\setup.ps1
```

#### Option 2: Git Bash

```bash
# Clone this repository
git clone https://github.com/ljchg12-hue/dotfiles-windows.git ~/dotfiles-windows

# Run setup script
cd ~/dotfiles-windows
powershell -ExecutionPolicy Bypass -File setup.ps1
```

## 📁 Structure

```
dotfiles-windows/
├── claude/
│   ├── CLAUDE.md              # Global Claude Code settings
│   ├── agents/                # Sub-agent definitions (31)
│   ├── hooks/                 # Pre/Post action hooks
│   ├── scripts/               # Automation scripts (Windows compatible)
│   └── forensics/             # Forensics tools config
├── ai-cli/
│   └── AI_CLI_RULES.md        # AI CLI orchestration rules
├── mcp.template.json          # MCP server template
├── setup.ps1                  # Windows PowerShell setup
├── .gitignore
└── README.md
```

## 🔧 Features

### ABSOLUTE RULES Enforcement
- ✅ Work permission protocol (Rule #5)
- ✅ Parallel processing 3-7 items (Rule #3)
- ✅ Multi-source validation (Rule #4)
- ✅ Standardized reporting (Rule #7)

### Windows Compatibility
- ✅ PowerShell setup script
- ✅ UTF-8 encoding for Python scripts
- ✅ Git Bash compatible hooks
- ✅ Windows path handling ($env:USERPROFILE)
- ✅ CRLF line endings handled

### Multi-AI Orchestration
- **Cloud CLI (4)**: Claude, Gemini, Codex, Copilot
- **Ollama Cloud S-Tier (4)**: 675B-1T models
- **Ollama Local (8-10)**: 70B+ models
- **Total**: 16+ AI sources in parallel

### Automation
- Pre-action hooks (permission enforcement)
- Post-action hooks (reporting validation)
- Parallel execution validator (UTF-8 fixed for Windows)
- Multi-source verification

## 📝 Configuration

### MCP Servers

MCP config is created at `%USERPROFILE%\.mcp.json`

**Total: 16 MCP Servers**

#### Core Servers (4)
- **filesystem**: Access to `%USERPROFILE%\projects` and home directory
- **github**: GitHub integration (requires `GITHUB_TOKEN`)
- **basic-memory**: Memory management
- **git**: Git operations

#### Web Automation (2)
- **puppeteer**: Headless Chrome automation
- **playwright**: E2E testing with multiple browsers

#### Database (2)
- **postgres**: PostgreSQL database (requires PostgreSQL installed)
- **sqlite**: SQLite database (`${HOME}/data`)

#### Productivity (5)
- **sequential-thinking**: Enhanced reasoning and planning
- **fetch**: Web page fetching
- **youtube-transcript**: YouTube video transcripts
- **obsidian**: Note management (`${HOME}/Documents/Notes`)
- **time**: Time and date utilities

#### Communication (1)
- **slack**: Slack workspace integration (requires `SLACK_BOT_TOKEN`, `SLACK_TEAM_ID`)

#### Windows-Specific (1)
- **everything**: Ultra-fast Windows file search (requires Everything installed)

#### Docker Gateway (1)
- **docker-gateway**: Access to 220+ on-demand MCP servers via Docker
  - Servers only load when needed (context-saving!)
  - Requires Docker Desktop running

### Environment Variables

Add to your Windows environment or PowerShell profile (`$PROFILE`):

```powershell
$env:PROJECTS_DIR = "$env:USERPROFILE\projects"
$env:CLAUDE_CONFIG = "$env:USERPROFILE\.claude"
$env:GITHUB_TOKEN = "your_github_token_here"  # Optional
```

### Python Scripts UTF-8 Support

All Python scripts include Windows UTF-8 encoding fix:

```python
# Windows에서 UTF-8 출력 강제
if sys.platform == 'win32':
    sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')
    sys.stderr = io.TextIOWrapper(sys.stderr.buffer, encoding='utf-8')
```

## 🔄 Syncing Updates

```powershell
# Pull latest changes
cd $env:USERPROFILE\dotfiles-windows
git pull origin main

# Re-run setup
.\setup.ps1
```

## 🛠️ Customization

### Adding New Agents

1. Create agent file in `claude/agents/`
2. Follow naming: `agent-name.md`
3. Run setup to copy to `%USERPROFILE%\.claude\agents\`

### Modifying Hooks

Edit files in `claude/hooks/`:
- `pre-action.sh` - Before tool execution (Git Bash)
- `post-action.sh` - After tool execution (Git Bash)

**Note**: Hooks run in Git Bash environment on Windows

### Modifying Scripts

Edit files in `claude/scripts/`:
- Bash scripts: Use Git Bash compatible syntax
- Python scripts: Include UTF-8 encoding fix for Windows

## 🪟 Windows-Specific Notes

### Git Bash vs PowerShell

- **Setup**: PowerShell (`setup.ps1`)
- **Hooks**: Git Bash (`.sh` scripts)
- **Python Scripts**: Both (UTF-8 fixed)
- **MCP Servers**: Node.js (npx)

### Path Conventions

- **PowerShell**: `$env:USERPROFILE` → `C:\Users\USERNAME`
- **Git Bash**: `$HOME` or `~` → `/c/Users/USERNAME`
- **MCP JSON**: `${HOME}` → expands to user home

### Line Endings

Repository uses:
- `.gitattributes` for proper CRLF/LF handling
- `.sh` files: LF (Unix-style)
- `.ps1` files: CRLF (Windows-style)
- `.md` files: CRLF (Windows-style)

## 📊 Version

- **Version**: 2.4 Windows Edition
- **Last Updated**: 2025-12-29
- **Based on**: Linux dotfiles v2.4
- **Enforcement**: 100% ABSOLUTE RULES

## 🔗 References

- [Claude Code CLI](https://github.com/anthropics/claude-code)
- [MCP Servers](https://github.com/modelcontextprotocol)
- [ABSOLUTE RULES](./claude/CLAUDE.md)
- [Linux Version](https://github.com/ljchg12-hue/dotfiles)

## ⚙️ Troubleshooting

### PowerShell Execution Policy

If you get execution policy error:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

Or run once with bypass:

```powershell
powershell -ExecutionPolicy Bypass -File setup.ps1
```

### Git Bash Not Found

Install Git for Windows: https://git-scm.com/download/win

### Python UTF-8 Errors

Make sure Python scripts include the UTF-8 fix (already included in this repo).

### GitHub CLI Not Found

Install via winget:

```powershell
winget install --id GitHub.cli
```

## 📄 License

MIT License - Feel free to use and modify

---

**🪟 Windows Edition** | Made with ❤️ for Windows users
