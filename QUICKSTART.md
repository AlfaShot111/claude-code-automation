# Quick Start Guide

Get up and running with Claude Code Automation in 5 minutes!

## Step 1: Install Prerequisites

### Ubuntu/Debian
```bash
sudo apt update
sudo apt install tmux expect
```

### macOS
```bash
brew install tmux expect
```

### Claude CLI
```bash
npm install -g @anthropic-ai/claude-code
```

## Step 2: Install Claude Automation

```bash
# Download (or clone) this repository
cd ~/
# ... extract or clone the files ...

# Run installer
cd claude-automation
chmod +x install.sh
./install.sh
```

Follow the prompts:
- Press Enter to use default location (`~/claude_automation`)
- Let it configure your `~/.bashrc`

## Step 3: Configure Your Projects

```bash
# Copy example config
cp ~/claude_automation/config.example.sh ~/claude_automation/config.sh

# Edit it
nano ~/claude_automation/config.sh
```

Add your projects:
```bash
export PROJECTS_BASE="$HOME/projects"

declare -A PROJECTS=(
    ["_app"]="my_app"
    ["_web"]="my_app/web"
    ["_api"]="my_app/api"
)
```

Save and exit (Ctrl+X, Y, Enter)

## Step 4: Reload Shell

```bash
source ~/.bashrc
```

You should see:
```
✅ Claude shortcuts loaded (v4.0 - 3 projects). Type 'cchelp' for help.
```

## Step 5: Test It!

### Try the interactive launcher
```bash
ccl
```

Select a project and launch mode. That's it!

### Or use direct commands
```bash
# Navigate to project
app

# Launch Claude
ccode

# Or in tmux
tccode_app
```

## Common Commands

| Command | What it does |
|---------|--------------|
| `ccl` | Interactive launcher (easiest!) |
| `ccla` | Manage existing sessions |
| `ccode` | Launch Claude here |
| `tccode` | Launch Claude in tmux |
| `app` | Go to 'app' project |
| `tccode_app` | Launch in tmux in 'app' |
| `cchelp` | Show all commands |

## Your First Session

1. Launch interactive menu:
   ```bash
   ccl
   ```

2. Select your project (type number or code)

3. Choose launch location:
   - `1` = Here (direct)
   - `2` = In tmux (background)

4. Choose variant:
   - `1` = Normal
   - `2` = Resume previous
   - `3` = With /prime command

5. Done! Claude starts automatically.

## Managing Sessions

```bash
# Show all sessions
ccla

# Cycle through all
tcall

# Quick status
tcstatus
```

## Tips

- Use `tmux` for long-running sessions that persist
- Use `ccla` to quickly jump between projects
- Use `0` in ccla to clean up detached sessions
- Press `Ctrl+B D` to detach from tmux (session keeps running)

## Need Help?

```bash
cchelp          # Show all commands
cchelp_update   # Regenerate help file
```

## Troubleshooting

### "Command not found"
```bash
source ~/.bashrc
```

### "Session already exists"
Choose option `1` to attach or `2` to recreate

### "tmux not found"
```bash
sudo apt install tmux  # Ubuntu/Debian
brew install tmux      # macOS
```

---

**That's it! You're ready to go.** 🚀

For more details, see [README.md](README.md)
