# Claude Code Automation

Powerful automation system for launching Claude Code in multiple projects via tmux sessions. Create, manage, and switch between Claude sessions with ease.

## Features

- **Interactive Launcher** - Menu-driven session creation
- **Session Manager** - Attach, delete, and organize sessions
- **Multi-Project Support** - Work on multiple projects simultaneously
- **Smart Shortcuts** - Quick access to any project
- **Tmux Integration** - Background sessions that persist
- **Prime Automation** - Auto-send `/prime` command on startup

## Quick Start

### 1. Installation

```bash
# Clone or download this repository
cd ~/
git clone https://github.com/yourusername/claude-automation.git
cd claude-automation

# Run installer
chmod +x install.sh
./install.sh
```

The installer will:
- Check prerequisites (tmux, claude, expect)
- Copy files to installation directory
- Configure your ~/.bashrc
- Help you set up projects

### 2. Configure Projects

Edit the configuration file:

```bash
nano ~/claude_automation/config.sh
```

Add your projects:

```bash
declare -A PROJECTS=(
    ["_myapp"]="path/to/myapp"
    ["_api"]="path/to/api"
    ["_web"]="path/to/web"
)
```

### 3. Reload Shell

```bash
source ~/.bashrc
```

### 4. Start Using

```bash
# Interactive launcher
ccl

# Or use shortcuts
tccode_myapp      # Launch tmux + claude in myapp
ccoder_api        # Launch claude --resume in api
```

## Prerequisites

### Required

- **Bash** 4.0+ (usually pre-installed)
- **tmux** - Terminal multiplexer
  ```bash
  # Ubuntu/Debian
  sudo apt install tmux

  # macOS
  brew install tmux
  ```

- **Claude CLI** - Anthropic's Claude Code
  ```bash
  npm install -g @anthropic-ai/claude-code
  ```

### Optional

- **expect** - For automatic `/prime` command (ccodep)
  ```bash
  sudo apt install expect
  ```

## Usage

### Interactive Launcher (ccl)

The easiest way to create new sessions:

```bash
ccl
```

Menu-driven interface:
1. Select project (number or code)
2. Choose where to run (here / tmux)
3. Choose variant (ccode / ccoder / ccodep)

### Session Manager (ccla)

Manage existing sessions:

```bash
ccla
```

Features:
- View all active sessions
- Attach to sessions
- Delete sessions (with confirmation)
- Delete all detached sessions
- Create new sessions (launches ccl)

### Direct Commands

#### Navigate to projects

```bash
myapp              # cd to myapp directory
api                # cd to api directory
```

#### Launch Claude (current directory)

```bash
ccode              # Claude Code
ccoder             # Claude Code --resume
ccodep             # Claude Code + /prime
```

#### Launch in tmux (current directory)

```bash
tccode             # tmux + Claude
tccoder            # tmux + Claude --resume
tccodep            # tmux + Claude + /prime
```

#### Launch in specific project

```bash
ccode_myapp        # Claude in myapp
ccoder_api         # Claude --resume in api
ccodep_web         # Claude + /prime in web

tccode_myapp       # tmux + Claude in myapp
tccoder_api        # tmux + Claude --resume in api
tccodep_web        # tmux + Claude + /prime in web
```

#### Multiple sessions

```bash
tccode_myapp_api        # 2 windows: myapp + api
tccodep_web_api_myapp   # 3 windows with /prime

auto_open myapp api web # Create 3 detached sessions
```

### Session Management

```bash
tcall              # Cycle through all sessions
tcstatus           # Show session status
tclist             # Detailed session info
```

### Tmux Commands

```bash
ta                 # Attach to last session
tad                # Attach and detach others
tls                # List sessions
tn NAME            # New session
tk NAME            # Kill session
tka                # Kill all sessions (careful!)
```

### Inside tmux

| Key | Action |
|-----|--------|
| `Ctrl+B D` | Detach (session continues) |
| `Ctrl+B S` | List sessions |
| `Ctrl+B W` | List windows |
| `Ctrl+B [` | Scroll mode (Q to exit) |

### Help

```bash
cchelp             # Show help
cchelp_update      # Update commands.txt
```

## Configuration

### Environment Variables

Set these in `~/claude_automation/config.sh`:

```bash
# Base directory for projects
export PROJECTS_BASE="$HOME/projects"

# Path to automation scripts (auto-detected)
export CLAUDE_AUTOMATION_DIR="$HOME/claude_automation"
```

### Project Definitions

Define your projects in `config.sh`:

```bash
declare -A PROJECTS=(
    ["_shortcode"]="relative/path/from/PROJECTS_BASE"
)
```

**Examples:**

```bash
# Web application
declare -A PROJECTS=(
    ["_app"]="myapp"
    ["_front"]="myapp/frontend"
    ["_back"]="myapp/backend"
    ["_api"]="myapp/api"
)

# Microservices
declare -A PROJECTS=(
    ["_auth"]="services/auth"
    ["_user"]="services/user"
    ["_payment"]="services/payment"
)

# Multiple clients
declare -A PROJECTS=(
    ["_client1"]="clients/acme"
    ["_client2"]="clients/techstart"
    ["_shared"]="shared_tools"
)
```

## Examples

### Example 1: Start New Project

```bash
# Launch interactive menu
ccl

# Select project: myapp
# Where: tmux
# Variant: ccodep (with /prime)
# → Session created and attached!
```

### Example 2: Multiple Projects

```bash
# Create 3 sessions at once
auto_open myapp api web

# Or use shortcut for 2 projects
tccode_myapp_api
```

### Example 3: Resume Work

```bash
# Show active sessions
ccla

# Select session to attach
# Session list shows: myapp, api, web
# Choose myapp → attached!
```

### Example 4: Clean Up

```bash
# Launch session manager
ccla

# Press 0 to delete all detached sessions
# Confirm → all detached sessions removed
```

## VS Code Integration

Example `.vscode/tasks.json`:

```json
{
    "version": "2.0.0",
    "tasks": [
        {
            "label": "Open Claude Session",
            "type": "shell",
            "command": "tmux attach -t ${input:sessionName}",
            "problemMatcher": []
        }
    ],
    "inputs": [
        {
            "id": "sessionName",
            "type": "promptString",
            "description": "Session name"
        }
    ]
}
```

## File Structure

```
~/claude_automation/
├── claude_shortcuts.sh       # Main script (aliases, functions)
├── launcher.sh               # ccl - interactive launcher
├── attach_session.sh         # ccla - session manager
├── auto_open_sessions.sh     # auto_open - bulk creation
├── config.sh                 # Your configuration
├── config.example.sh         # Configuration examples
├── README.md                 # This file
└── install.sh                # Installation script
```

## Troubleshooting

### Commands not found after installation

```bash
# Reload bashrc
source ~/.bashrc

# Check if line was added
grep "claude_shortcuts" ~/.bashrc
```

### Session already exists

The launcher will ask if you want to:
1. Attach to existing
2. Kill and create new
3. Cancel

### tmux not working

```bash
# Check tmux is installed
tmux -V

# Check for running sessions
tmux ls
```

### expect not found (ccodep fails)

```bash
# Install expect
sudo apt install expect

# Or skip ccodep and use ccode/ccoder instead
```

## Advanced Usage

### Custom Claude Flags

Edit `claude_shortcuts.sh` to add custom flags:

```bash
alias ccode='claude --dangerously-skip-permissions --your-flag'
```

### Custom Shortcuts

Add to your `config.sh`:

```bash
alias mycommand='tccodep_myapp'
```

### Integration with Other Tools

Use with other terminal multiplexers or tools:

```bash
# Use with screen instead of tmux
screen -S myapp -dm claude --dangerously-skip-permissions
```

## FAQ

**Q: Can I use this without tmux?**
A: Yes! Use `ccode`, `ccoder`, `ccodep` commands directly. Tmux is only needed for background sessions.

**Q: How do I add a new project?**
A: Edit `~/claude_automation/config.sh` and add to PROJECTS array, then `source ~/.bashrc`.

**Q: Can I change the installation directory?**
A: Yes, specify a different path during installation, or move the directory and update `~/.bashrc`.

**Q: Does this work on macOS?**
A: Yes! Make sure you have bash 4.0+ (`brew install bash`) and tmux installed.

**Q: Can I use relative paths for projects?**
A: Yes, all project paths are relative to `PROJECTS_BASE`.

## Contributing

Contributions welcome! Please:
1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

MIT License - see LICENSE file for details

## Credits

Created for efficient Claude Code workflow management.

## Support

- Issues: [GitHub Issues](https://github.com/yourusername/claude-automation/issues)
- Docs: This README
- Help: `cchelp` command

---

**Happy coding with Claude!** 🚀
