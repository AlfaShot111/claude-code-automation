# AGENT SETUP GUIDE: Claude Code Automation System

**Version:** 1.0
**Last Updated:** 2025-12-01
**Target Audience:** AI Agents performing installation and setup

---

## 1. Overview

### What is this project?

The **Claude Code Automation System** is a comprehensive bash-based automation framework designed to streamline the workflow of managing multiple Claude Code sessions across different projects using tmux.

### Who is this for?

- Developers working on multiple projects simultaneously
- Teams needing organized Claude Code session management
- Users who want quick navigation between projects
- Anyone looking to automate repetitive Claude Code launch tasks

### What does it automate?

- **Project Navigation:** Instant `cd` to any configured project via short aliases
- **Claude Code Launch:** Three variants (normal, resume, prime) with single commands
- **Tmux Integration:** Background session management with automatic attachment
- **Multi-Session Support:** Create and manage multiple Claude sessions simultaneously
- **Interactive Menus:** User-friendly interfaces for session creation and management
- **Dynamic Commands:** Automatically generated commands based on project configuration

---

## 2. Prerequisites

### Required Software

Before installation, ensure these tools are installed:

1. **bash** (version 4.0+)
2. **tmux** (terminal multiplexer)
3. **expect** (for automation scripting)
4. **claude-code** (Claude CLI)

### Verification Commands

Run these commands to check your environment:

```bash
# Check bash version (should be 4.0+)
bash --version

# Check if tmux is installed
tmux -V

# Check if expect is installed
expect -v

# Check if claude-code is installed
claude --version

# Check if .bashrc exists
ls -la ~/.bashrc
```

### Expected Output

```
bash --version
GNU bash, version 5.1.16(1)-release (x86_64-pc-linux-gnu)

tmux -V
tmux 3.3a

expect -v
expect version 5.45.4

claude --version
claude-code 0.1.0

ls -la ~/.bashrc
-rw-r--r-- 1 user user 3526 Dec 01 10:00 /home/user/.bashrc
```

### Installation of Missing Dependencies

If any tool is missing, install it:

```bash
# Ubuntu/Debian
sudo apt update
sudo apt install -y bash tmux expect

# Install claude-code (follow official instructions)
npm install -g @anthropic/claude-code
```

---

## 3. Installation Steps

### Step 1: Clone Repository

```bash
cd ~/
git clone <repository-url> claude_automation
```

Or if you're copying files manually, skip to Step 2.

### Step 2: Choose Installation Directory

**IMPORTANT:** The default installation path is:
```
/home/alfashot111/projects/0_tools/claude_automation/
```

If you want to use a **different path**, you MUST update ALL paths in the scripts. For this guide, we'll use the default path.

Create the directory structure:

```bash
mkdir -p ~/projects/0_tools/claude_automation
cd ~/projects/0_tools/claude_automation
```

### Step 3: Copy Files

Copy these essential files to your installation directory:

```bash
# Main files (required)
claude_shortcuts.sh         # Core functionality
launcher.sh                 # Interactive launcher (ccl)
attach_session.sh          # Session manager (ccla)
auto_open_sessions.sh      # Multi-session creator
commands.txt               # Help reference
README.md                  # Documentation
```

Ensure executable permissions:

```bash
chmod +x launcher.sh
chmod +x attach_session.sh
chmod +x auto_open_sessions.sh
```

### Step 4: Configure Paths

Open `claude_shortcuts.sh` and verify/update the project mappings:

```bash
nano claude_shortcuts.sh
```

Find the `PROJECTS` array (around line 20):

```bash
declare -A PROJECTS=(
    ["_tools"]="0_tools"
    ["_ca"]="0_tools/claude_automation"
    ["_yt"]="0_tools/Youtube_analyzer_v2"
    ["_ytw"]="0_tools/youtube_useful_web"
    ["_maps"]="0_tools/MapsScraping"
    ["_gm"]="0_tools/MapsScraping/GoogleMaps"
    ["_ym"]="0_tools/MapsScraping/YandexMaps"
    ["_pm"]="Google_Cloud_Monitoring/process-monitoring"
    ["_tg"]="Monitoring_bot/TG_integration"
    ["_vk"]="Monitoring_bot/VK_integration"
    ["_gal"]="Researches/ГалинаМама"
    ["_sab"]="Researches/Сабина"
    ["_yar"]="Researches/Ярослав"
)
```

**CRITICAL:** All paths are relative to `/home/alfashot111/projects/`. If your username or projects directory is different, update line 171:

```bash
# FROM:
eval "alias $project_short='cd /home/alfashot111/projects/$project_path'"

# TO (example):
eval "alias $project_short='cd /home/YOUR_USERNAME/YOUR_PATH/$project_path'"
```

**TEST IMMEDIATELY:**
```bash
source claude_shortcuts.sh
pm  # Should cd to your process-monitoring project
pwd  # Verify you're in the correct directory
```

### Step 5: Add Projects

To add your own projects, edit the `PROJECTS` array:

```bash
# Add new project
["_myproject"]="path/to/myproject"
```

Also update the folder organization (around line 18):

```bash
declare -A FOLDER_PROJECTS=(
    ["0_tools"]="tools ca yt ytw maps gm ym myproject"  # Add "myproject" here
    ["Google_Cloud_Monitoring"]="pm"
    ["Monitoring_bot"]="tg vk"
    ["Researches"]="gal sab yar"
)
```

If adding a new folder category:

```bash
declare -A FOLDER_EMOJIS=(
    ["0_tools"]="🛠️"
    ["Google_Cloud_Monitoring"]="☁️"
    ["Monitoring_bot"]="🤖"
    ["Researches"]="📚"
    ["My_Category"]="🎯"  # Add new category
)
```

**TEST IMMEDIATELY:**
```bash
source claude_shortcuts.sh
myproject  # Should cd to your new project
pwd
```

### Step 6: Update .bashrc

Add the loader to your `~/.bashrc`:

```bash
# Open .bashrc
nano ~/.bashrc

# Add to the END of the file:
# ═══════════════════════════════════════════════════════
# Claude Code Automation
# ═══════════════════════════════════════════════════════
if [ -f ~/projects/0_tools/claude_automation/claude_shortcuts.sh ]; then
    source ~/projects/0_tools/claude_automation/claude_shortcuts.sh
fi
```

**IMPORTANT:** Make sure there are NO duplicate sections! Search for "Claude" in .bashrc first:

```bash
grep -n "Claude" ~/.bashrc
```

If you find existing Claude automation sections, **remove the old ones** before adding the new one.

**CRITICAL CHECK:** Verify .bashrc syntax:

```bash
bash -n ~/.bashrc
```

If you see ANY errors like:
```
.bashrc: line 42: syntax error near unexpected token 'fi'
```

This means there's a syntax error. Common causes:
- Missing `fi` for an `if` statement
- Extra `fi` without matching `if`
- Duplicate sections

Fix by reviewing the structure of all `if` statements.

**Reload .bashrc:**

```bash
source ~/.bashrc
```

You should see:
```
✅ Claude shortcuts loaded (v3.7 - 13 projects). Type 'cchelp' for help.
```

### Step 7: Test Installation

Run this comprehensive test checklist:

#### Test 1: Help Command
```bash
cchelp
```
**Expected:** Full help text displays without errors.

#### Test 2: Project Navigation
```bash
# Test a few projects
pm
pwd  # Should show: /home/alfashot111/projects/Google_Cloud_Monitoring/process-monitoring

tg
pwd  # Should show: /home/alfashot111/projects/Monitoring_bot/TG_integration

ca
pwd  # Should show: /home/alfashot111/projects/0_tools/claude_automation
```

#### Test 3: Interactive Launcher
```bash
ccl
```
**Expected:** Interactive menu appears with:
- List of all projects organized by folders
- Prompts for project selection
- Prompts for launch mode (direct/tmux)
- Prompts for variant (ccode/ccoder/ccodep)

**Test Action:** Choose option `q` to quit without creating a session.

#### Test 4: Session Manager
```bash
ccla
```
**Expected:**
- If no sessions exist: "⚠️ Нет активных tmux сессий"
- If sessions exist: List of active sessions with options

**Test Action:** Choose option `q` to quit.

#### Test 5: Create Test Session
```bash
# Go to a project
pm

# Create a tmux session with Claude Code
tccode
```
**Expected:**
- Tmux session created with name matching project
- Claude Code starts inside tmux
- You're attached to the session

**Test Action:** Detach with `Ctrl+B D`.

#### Test 6: List Sessions
```bash
tls
```
**Expected:** Shows your test session (e.g., "pm").

#### Test 7: Attach to Session
```bash
ta pm
```
**Expected:** Re-attaches to the "pm" session.

**Test Action:** Detach again with `Ctrl+B D`.

#### Test 8: Delete Session
```bash
tk pm
```
**Expected:** Session "pm" is killed and removed.

#### Test 9: Generate Commands Help
```bash
cchelp_update
```
**Expected:** "✅ Updated /home/alfashot111/projects/0_tools/claude_automation/commands.txt"

#### Test 10: Dynamic Command
```bash
# Test single project + ccode
ccode_pm
```
**Expected:** Opens Claude Code in the PM project directory.

#### Test 11: Prime Automation
```bash
# Test in current directory
cd ~/projects/0_tools/claude_automation
ccodep
```
**Expected:**
- Claude Code starts
- Automatically sends `/prime` command
- Control returns to user for interaction

**Test Action:** Exit Claude with `Ctrl+C` or `/exit`.

---

## 4. Configuration Guide

### How to Add Your Own Projects

#### Step 1: Define the Project

Edit `claude_shortcuts.sh`:

```bash
nano ~/projects/0_tools/claude_automation/claude_shortcuts.sh
```

Add to the `PROJECTS` array:

```bash
declare -A PROJECTS=(
    # ... existing projects ...
    ["_newproj"]="path/to/newproject"
)
```

#### Step 2: Add to Folder Organization

In the same file, add the project code to the appropriate folder:

```bash
declare -A FOLDER_PROJECTS=(
    ["0_tools"]="tools ca yt ytw maps gm ym newproj"  # Added "newproj"
    # ... other folders ...
)
```

#### Step 3: Reload Configuration

```bash
source ~/.bashrc
```

#### Step 4: Test New Project

```bash
# Test navigation
newproj
pwd

# Test command generation
ccl  # Should show newproj in the menu
```

### Configuration Examples

#### Example 1: Simple Project

```bash
# Project in ~/projects/my_app/
["_app"]="my_app"

# Add to folder
declare -A FOLDER_PROJECTS=(
    ["0_tools"]="tools ca yt ytw maps gm ym app"
)
```

Usage:
```bash
app          # cd to my_app
ccode_app    # Claude in my_app
tccode_app   # tmux + Claude in my_app
```

#### Example 2: Nested Project

```bash
# Project in ~/projects/clients/acme/frontend/
["_acme"]="clients/acme/frontend"

# Add new folder category
declare -A FOLDER_EMOJIS=(
    ["Clients"]="💼"
)

declare -A FOLDER_PROJECTS=(
    ["Clients"]="acme"
)
```

Usage:
```bash
acme           # cd to clients/acme/frontend
tccodep_acme   # tmux + Claude + /prime in acme
```

#### Example 3: Multiple Related Projects

```bash
# Backend and Frontend
["_backend"]="myapp/backend"
["_frontend"]="myapp/frontend"
["_mobile"]="myapp/mobile"

# Add to folder
declare -A FOLDER_PROJECTS=(
    ["MyApp"]="backend frontend mobile"
)

declare -A FOLDER_EMOJIS=(
    ["MyApp"]="🚀"
)
```

Usage:
```bash
# Open all three at once
tccode_backend_frontend_mobile

# Or individually
backend
tccode
```

### Path Configuration Rules

1. **All paths are relative** to `/home/alfashot111/projects/`
2. **Use forward slashes** for subdirectories
3. **No leading or trailing slashes** in project paths
4. **Project codes must be unique** (use underscores: `_proj`)
5. **Short codes are lowercase** letters only (no numbers, no special chars)

---

## 5. Testing Guide

### Comprehensive Test Checklist

Work through this checklist systematically after installation:

- [ ] **Environment Verification**
  - [ ] `bash --version` shows 4.0+
  - [ ] `tmux -V` shows version
  - [ ] `expect -v` shows version
  - [ ] `claude --version` shows version

- [ ] **File Verification**
  - [ ] All scripts exist in installation directory
  - [ ] Scripts have execute permissions
  - [ ] `~/.bashrc` contains loader section
  - [ ] No syntax errors in `.bashrc` (`bash -n ~/.bashrc`)

- [ ] **Basic Functionality**
  - [ ] `source ~/.bashrc` shows success message
  - [ ] `cchelp` displays help text
  - [ ] `cchelp_update` regenerates help file

- [ ] **Project Navigation**
  - [ ] Test at least 3 project aliases (e.g., `pm`, `tg`, `ca`)
  - [ ] `pwd` confirms correct directory after each
  - [ ] Both formats work: `pm` and `_pm`

- [ ] **Interactive Menus**
  - [ ] `ccl` shows launcher menu
  - [ ] All projects listed correctly
  - [ ] Can navigate menu and quit with `q`
  - [ ] `ccla` shows session manager
  - [ ] Can handle "no sessions" case gracefully

- [ ] **Session Creation (Direct)**
  - [ ] `ccode` launches Claude in current directory
  - [ ] `ccoder` launches Claude with --resume
  - [ ] `ccodep` launches Claude and sends /prime

- [ ] **Session Creation (Tmux)**
  - [ ] `tccode` creates tmux session and attaches
  - [ ] `tccoder` creates session with --resume
  - [ ] `tccodep` creates session with /prime

- [ ] **Session Management**
  - [ ] `tls` lists active sessions
  - [ ] `ta` attaches to session
  - [ ] `tk SESSION` kills specific session
  - [ ] `Ctrl+B D` detaches from session
  - [ ] `ccla` can attach/delete sessions

- [ ] **Dynamic Commands (Single Project)**
  - [ ] `ccode_pm` launches in PM
  - [ ] `ccoder_tg` launches in TG with --resume
  - [ ] `ccodep_yt` launches in YT with /prime
  - [ ] `tccode_ca` creates tmux session in CA
  - [ ] `tccodep_pm` creates tmux with /prime in PM

- [ ] **Dynamic Commands (Multiple Projects)**
  - [ ] `tccode_pm_tg` creates 2 windows
  - [ ] `tccodep_pm_tg_vk` creates 3 windows with /prime
  - [ ] Each window opens in correct directory
  - [ ] Can switch between windows with `Ctrl+B 0`, `Ctrl+B 1`, etc.

- [ ] **Multi-Session Management**
  - [ ] `auto_open pm tg` creates 2 sessions
  - [ ] `tcall` cycles through all sessions
  - [ ] `tcstatus` shows brief status
  - [ ] `tclist` shows detailed info

- [ ] **Edge Cases**
  - [ ] Attempting to create existing session prompts for action
  - [ ] Deleting session requires confirmation
  - [ ] Invalid project code shows error
  - [ ] Empty session list handled gracefully
  - [ ] Deleting all detached sessions works (`ccla` → `0`)

---

## 6. Troubleshooting

### Problem: `bash: ccodep: command not found`

**Cause:** Shortcuts not loaded into current shell.

**Solution:**
```bash
source ~/.bashrc
```

**Prevention:** Ensure `.bashrc` contains the loader section and is executed on every new terminal.

---

### Problem: `.bashrc: syntax error near unexpected token 'fi'`

**Cause:** Duplicate sections or mismatched `if`/`fi` statements in `.bashrc`.

**Diagnosis:**
```bash
bash -n ~/.bashrc
```

Look for line numbers in error message.

**Solution:**

1. **Find duplicate Claude sections:**
```bash
grep -n "Claude" ~/.bashrc
```

2. **Find all if/fi pairs:**
```bash
grep -n "^if\|^fi" ~/.bashrc
```

3. **Remove duplicates** or fix mismatched pairs.

4. **Template for correct structure:**
```bash
if [ -f ~/path/to/file.sh ]; then
    source ~/path/to/file.sh
fi
```

5. **Verify fix:**
```bash
bash -n ~/.bashrc
```

---

### Problem: `ccodep` infinitely loops entering `/prime`

**Cause:** Old version using `exp_continue` in expect script (pre-v3.6).

**Solution:**

This was fixed in v3.6. Ensure you have the latest `claude_shortcuts.sh`:

```bash
grep "interact" ~/projects/0_tools/claude_automation/claude_shortcuts.sh
```

Should show:
```bash
interact
```

If you see `exp_continue` instead, update the `ccodep()` function:

```bash
ccodep() {
    local expect_script=$(mktemp)
    cat > "$expect_script" << 'EXPECT_EOF'
#!/usr/bin/expect -f
set timeout 30
spawn claude --dangerously-skip-permissions
expect {
    timeout { puts "\nTimeout waiting for Claude"; exit 1 }
    -re "Try.*\r" {
        send "/prime\r"
        interact
    }
}
EXPECT_EOF
    chmod +x "$expect_script"
    "$expect_script"
    local exit_code=$?
    rm "$expect_script"
    return $exit_code
}
```

Reload:
```bash
source ~/.bashrc
```

---

### Problem: Tmux right-click creates panes instead of pasting

**Cause:** Default tmux behavior binds right-click to pane splitting.

**Solution:**

Create/edit `~/.tmux.conf`:

```bash
nano ~/.tmux.conf
```

Add:
```bash
# Disable right-click pane creation
unbind-key -T root MouseDown3Pane

# Enable mouse mode for scrolling and selection
set -g mouse on
```

Reload tmux configuration:
```bash
tmux source-file ~/.tmux.conf
```

Or restart tmux:
```bash
tmux kill-server
tmux
```

---

### Problem: Ctrl+Shift+C doesn't copy in tmux

**Cause:** Web browser (code-server) intercepts the key combination.

**Solutions:**

**Option 1: Use Mouse Copy (Recommended)**
1. Enable tmux mouse mode (see above)
2. Select text with mouse
3. Text is automatically copied to clipboard
4. Right-click to paste

**Option 2: Tmux Copy Mode**
```
1. Enter copy mode: Ctrl+B [
2. Navigate with arrow keys
3. Start selection: Space
4. End selection: Enter
5. Paste: Ctrl+B ]
```

**Option 3: Terminal-based Copy**
```bash
# If running in actual terminal (not web):
# Select text, then:
Shift+Ctrl+C  # Copy
Shift+Ctrl+V  # Paste
```

**Note:** This is a known limitation of web-based VS Code (code-server). Physical terminal access doesn't have this issue.

---

### Problem: New terminals don't open automatically

**Cause:** Code-server (web VS Code) doesn't support programmatic terminal creation via scripts.

**Expected Behavior:** This is NOT a bug - it's a limitation of the web environment.

**Solution:**

When using `auto_open` or multiple sessions:

1. Script creates tmux sessions in background
2. Script prints attachment commands
3. **You must manually open new terminals** in VS Code
4. Copy and paste the attachment commands

**Example Workflow:**
```bash
$ auto_open pm tg vk

🚀 Создание 3 tmux сессий...
✅ Сессия 'pm' создана
✅ Сессия 'tg' создана
✅ Сессия 'vk' создана

📱 ОТКРОЙ НОВЫЕ ТЕРМИНАЛЫ В CODE-SERVER
Для каждой сессии открой новый терминал и выполни:

  📦 pm: tmux attach -t pm
  📦 tg: tmux attach -t tg
  📦 vk: tmux attach -t vk

💡 Быстрый способ:
   1. Нажми '+' на панели терминалов
   2. Скопируй команду выше
   3. Вставь в новый терминал
   4. Повтори для других сессий
```

**Alternative:** Use `ccl` to create one session at a time - it will automatically attach.

---

### Problem: `Path not found` after moving project folder

**Cause:** Hardcoded paths in scripts no longer match actual directory structure.

**Solution:**

1. **Find all absolute paths in scripts:**
```bash
cd ~/projects/0_tools/claude_automation
grep -r "/home/alfashot111" .
```

2. **Update paths in:**
   - `claude_shortcuts.sh` (line ~171, ~457, ~461, ~464, ~472, ~481)
   - `launcher.sh` (line 8)
   - `attach_session.sh` (line 91)
   - `auto_open_sessions.sh` (line 8, 30)

3. **Use find-replace:**
```bash
# Example: Change username
find . -type f -name "*.sh" -exec sed -i 's/alfashot111/NEWUSERNAME/g' {} +

# Example: Change base path
find . -type f -name "*.sh" -exec sed -i 's|/home/alfashot111/projects|/home/newuser/workspace|g' {} +
```

4. **Verify all paths:**
```bash
# Test navigation
source ~/.bashrc
pm
pwd  # Should show correct path
```

5. **Regenerate help:**
```bash
cchelp_update
```

---

### Problem: `ccla` shows no sessions but tmux is running

**Cause:** Tmux server is running but no sessions exist.

**Diagnosis:**
```bash
tmux list-sessions
```

If output is:
```
no server running on /tmp/tmux-1000/default
```

Then no sessions exist - this is expected behavior.

**Solution:** Create a session using `ccl` or any `tccode` variant.

---

### Problem: Session created but can't attach

**Symptom:**
```bash
$ ta pm
error connecting to /tmp/tmux-1000/default (No such file or directory)
```

**Cause:** Session died due to process crash or was killed externally.

**Solution:**

1. **List all sessions:**
```bash
tmux ls
```

2. **If session doesn't exist, recreate it:**
```bash
ccl  # Use launcher
```

3. **If session exists but can't attach:**
```bash
# Kill and recreate
tmux kill-session -t pm
ccl
```

---

### Problem: Prime automation not working

**Symptoms:**
- `/prime` not sent automatically
- Command hangs waiting for input
- Expect script fails

**Diagnosis:**
```bash
# Test expect is installed
expect -v

# Test simple expect script
expect -c 'puts "Hello"'
```

**Solution 1: Install Expect**
```bash
sudo apt install expect
```

**Solution 2: Check Script Syntax**

View the `ccodep()` function:
```bash
grep -A 20 "ccodep()" ~/projects/0_tools/claude_automation/claude_shortcuts.sh
```

Should contain:
- `spawn claude --dangerously-skip-permissions`
- `expect` block with pattern matching
- `send "/prime\r"`
- `interact` (NOT `exp_continue`)

**Solution 3: Test Manually**

Create test expect script:
```bash
cat > /tmp/test_expect.sh << 'EOF'
#!/usr/bin/expect -f
set timeout 30
spawn claude --dangerously-skip-permissions
expect {
    timeout { puts "\nTimeout"; exit 1 }
    -re "Try.*\r" {
        send "/prime\r"
        interact
    }
}
EOF

chmod +x /tmp/test_expect.sh
/tmp/test_expect.sh
```

If this works, the issue is in the function. If it doesn't, expect or claude has issues.

---

### Problem: Commands work in one terminal but not another

**Cause:** New terminal hasn't loaded `.bashrc`.

**Solution:**

```bash
# Check if shortcuts loaded
type cchelp

# If "command not found", reload:
source ~/.bashrc
```

**Automatic Loading:**

Ensure your terminal runs bash as **login shell** or **interactive shell**:

```bash
# Check current shell
echo $SHELL
echo $0

# Should show: /bin/bash
```

If using `sh` or another shell, switch to bash:
```bash
bash
```

---

## 7. Advanced Configuration

### Working with Multiple Projects Simultaneously

#### Strategy 1: Grouped Sessions

Create related sessions together:

```bash
# Frontend + Backend + Database
tccode_frontend_backend_db
```

This creates ONE tmux session with THREE windows.

**Navigation:**
- `Ctrl+B 0` → frontend
- `Ctrl+B 1` → backend
- `Ctrl+B 2` → db
- `Ctrl+B W` → window list

#### Strategy 2: Separate Sessions

Create independent sessions:

```bash
auto_open frontend backend db
```

This creates THREE tmux sessions.

**Navigation:**
```bash
# Terminal 1
tmux attach -t frontend

# Terminal 2
tmux attach -t backend

# Terminal 3
tmux attach -t db
```

Or cycle through:
```bash
tcall  # Press Ctrl+B D to move to next
```

---

### Customizing Launch Commands

#### Add a New Claude Variant

Edit `claude_shortcuts.sh`:

```bash
# Add new alias (line ~183)
alias ccodefast='claude --dangerously-skip-permissions --no-tools'

# Add to command handler (line ~318)
case "$base_cmd" in
    ccode)  ;;
    ccoder) claude_cmd="$claude_cmd --resume" ;;
    ccodep) use_prime=true ;;
    ccodefast) claude_cmd="claude --dangerously-skip-permissions --no-tools" ;;
esac
```

Usage:
```bash
ccodefast        # Direct launch
tcodefast        # Tmux launch
ccodefast_pm     # In project PM
tccodefast_pm_tg # Multiple projects
```

---

### Adding Custom Startup Sequences

#### Example: Run tests before starting Claude

Create wrapper script `~/scripts/claude_with_tests.sh`:

```bash
#!/bin/bash
PROJECT_DIR="$1"
cd "$PROJECT_DIR" || exit 1

echo "Running tests..."
npm test

if [ $? -eq 0 ]; then
    echo "Tests passed! Starting Claude..."
    claude --dangerously-skip-permissions
else
    echo "Tests failed! Fix errors before continuing."
    read -p "Press enter to start Claude anyway..."
    claude --dangerously-skip-permissions
fi
```

Add to `claude_shortcuts.sh`:

```bash
alias ccodet='bash ~/scripts/claude_with_tests.sh "$(pwd)"'

# For tmux:
alias tccodet='tmux new-session -s "$(basename "$PWD")" "bash ~/scripts/claude_with_tests.sh \"$(pwd)\""'
```

---

### Project-Specific Configurations

#### Use Case: Different Claude options per project

Create `~/.claude_configs/`:

```bash
mkdir -p ~/.claude_configs
```

Create config files:

```bash
# ~/.claude_configs/pm.conf
--resume --no-tools

# ~/.claude_configs/tg.conf
--resume

# ~/.claude_configs/yt.conf
--no-tools
```

Update `command_not_found_handle` to read configs:

```bash
# In clause for ccode_* pattern
if [ -f ~/.claude_configs/${project}.conf ]; then
    local extra_flags=$(cat ~/.claude_configs/${project}.conf)
    (cd "$target_dir" && claude --dangerously-skip-permissions $extra_flags)
else
    (cd "$target_dir" && claude --dangerously-skip-permissions)
fi
```

---

## 8. Architecture Overview

### How command_not_found_handle Works

When you type a command that doesn't exist, bash calls `command_not_found_handle` function.

**Flow:**

```
User types: ccode_pm
      ↓
Bash: "ccode_pm not found"
      ↓
Call: command_not_found_handle("ccode_pm")
      ↓
Regex match: ^(ccode|ccoder|ccodep)_([a-z]+)$
      ↓
Extract: base_cmd = "ccode", project = "pm"
      ↓
Lookup: PROJECTS["_pm"] = "Google_Cloud_Monitoring/process-monitoring"
      ↓
Build path: /home/alfashot111/projects/Google_Cloud_Monitoring/process-monitoring
      ↓
Execute: (cd <path> && claude --dangerously-skip-permissions)
```

**Patterns Supported:**

1. `ccode_pm` → Direct launch in project
2. `tccode_pm` → Tmux launch in project
3. `tccode_pm_tg` → Multiple windows
4. `ccoder_pm` → With --resume flag
5. `ccodep_pm` → With /prime automation

---

### Dynamic Command Generation

Commands are NOT predefined - they're generated on-the-fly based on:

1. **Project mappings** in `PROJECTS` array
2. **Base commands** (ccode, ccoder, ccodep)
3. **Prefix** (t for tmux, none for direct)

**Example:**

Given projects: `["_pm"]="path/to/pm"` and `["_tg"]="path/to/tg"`

Automatically available commands:
```
ccode_pm, ccode_tg
ccoder_pm, ccoder_tg
ccodep_pm, ccodep_tg
tccode_pm, tccode_tg
tccoder_pm, tccoder_tg
tccodep_pm, tccodep_tg
tccode_pm_tg
tccoder_pm_tg
tccodep_pm_tg
... (all combinations)
```

**Total commands:** 6 base variants × N projects + all multi-project combinations

---

### Script Interaction Flow

```
~/.bashrc
   ↓ (sources)
claude_shortcuts.sh
   ↓ (defines)
PROJECTS, aliases, functions, command_not_found_handle
   ↓ (user runs)
ccl (launcher.sh)
   ↓ (displays menu)
User selects project/mode/variant
   ↓ (executes)
tmux + claude OR direct claude
   ↓ (user detaches)
ccla (attach_session.sh)
   ↓ (displays sessions)
User selects session → attach OR delete
```

---

## 9. File Reference

### claude_shortcuts.sh (Main Library)

**Role:** Core functionality - all aliases, functions, and command handling.

**Key Components:**
- `PROJECTS` array: Project path mappings
- `command_not_found_handle()`: Dynamic command routing
- `ccodep()`: Expect-based /prime automation
- `tccodep()`: Tmux /prime automation
- `tcall()`, `tcstatus()`, `tclist()`: Multi-session management
- `_generate_help()`: Help text generator
- Aliases: `ccode`, `ccoder`, `ta`, `tls`, etc.

**Can modify:** Yes - add projects, customize commands

**Auto-reloaded:** Only on `source ~/.bashrc` or new terminal

---

### launcher.sh (Interactive Launcher)

**Role:** Menu-driven session creation (`ccl` command).

**Features:**
- Lists all projects organized by folders
- Prompts for: project, location (direct/tmux), variant (ccode/ccoder/ccodep)
- Handles existing session conflicts
- Automatically attaches to created session

**Can modify:** Yes - customize menu appearance, add options

**Invoked by:** `ccl` alias

---

### attach_session.sh (Session Manager)

**Role:** Menu-driven management of existing sessions (`ccla` command).

**Features:**
- Lists active tmux sessions with status
- Attach to session
- Delete single session (with confirmation)
- Delete all detached sessions (with confirmation)
- Launch `ccl` to create new session (option `n`)

**Can modify:** Yes - customize menu, add batch operations

**Invoked by:** `ccla` alias

---

### auto_open_sessions.sh (Batch Creator)

**Role:** Create multiple tmux sessions at once.

**Features:**
- Accepts project codes as arguments
- Creates detached sessions for each
- Prints attachment commands for manual execution

**Can modify:** Yes - add auto-attach, add flags

**Invoked by:** `auto_open` function

---

### commands.txt (Help Reference)

**Role:** Static help text displayed by `cchelp`.

**Generated by:** `cchelp_update` function

**Can modify:** Yes, but will be overwritten by `cchelp_update`

**Recommended:** Modify `_generate_help()` in `claude_shortcuts.sh` instead

---

### README.md (User Documentation)

**Role:** User-facing documentation with examples and usage.

**Can modify:** Yes - update examples, add sections

**NOT loaded by system:** For human reading only

---

## 10. Example Workflows

### Workflow 1: New User Installs from Scratch

**Scenario:** Agent installing on a fresh Ubuntu server.

**Steps:**

```bash
# 1. Verify environment
bash --version
tmux -V
expect -v
claude --version

# If missing, install:
sudo apt update && sudo apt install -y tmux expect

# 2. Create directory
mkdir -p ~/projects/0_tools/claude_automation
cd ~/projects/0_tools/claude_automation

# 3. Copy files (assume files provided)
# ... files copied ...

# 4. Set permissions
chmod +x launcher.sh attach_session.sh auto_open_sessions.sh

# 5. Verify paths in claude_shortcuts.sh
grep "/home/" claude_shortcuts.sh

# If username different, update:
sed -i 's/alfashot111/YOUR_USERNAME/g' *.sh

# 6. Add to .bashrc
cat >> ~/.bashrc << 'EOF'

# ═══════════════════════════════════════════════════════
# Claude Code Automation
# ═══════════════════════════════════════════════════════
if [ -f ~/projects/0_tools/claude_automation/claude_shortcuts.sh ]; then
    source ~/projects/0_tools/claude_automation/claude_shortcuts.sh
fi
EOF

# 7. Check .bashrc syntax
bash -n ~/.bashrc

# 8. Load configuration
source ~/.bashrc

# Should see: ✅ Claude shortcuts loaded (v3.7 - 13 projects)

# 9. Test basic commands
cchelp
pm && pwd
tg && pwd

# 10. Create test session
cd ~/projects/0_tools/claude_automation
tccode

# 11. Detach and verify
# Press: Ctrl+B D
tls

# Should show: ca session

# 12. Test session manager
ccla

# Should list the "ca" session

# 13. Cleanup test
tk ca

# 14. Installation complete!
echo "Installation successful!"
```

---

### Workflow 2: Adding a New Project

**Scenario:** User wants to add project "api" at `~/projects/backend/api`.

**Steps:**

```bash
# 1. Edit claude_shortcuts.sh
nano ~/projects/0_tools/claude_automation/claude_shortcuts.sh

# 2. Find PROJECTS array (line ~20)
# Add:
    ["_api"]="backend/api"

# 3. Find FOLDER_PROJECTS (line ~26)
# Add to existing folder OR create new:

# Option A: Add to existing folder
declare -A FOLDER_PROJECTS=(
    ["0_tools"]="tools ca yt ytw maps gm ym api"  # Added "api"
    # ...
)

# Option B: Create new folder
declare -A FOLDER_EMOJIS=(
    # ... existing ...
    ["Backend"]="⚙️"
)

declare -A FOLDER_PROJECTS=(
    # ... existing ...
    ["Backend"]="api"
)

# Also update launcher.sh if adding new folder:
declare -a FOLDERS=("0_tools" "Google_Cloud_Monitoring" "Monitoring_bot" "Researches" "Backend")

# 4. Save and reload
source ~/.bashrc

# 5. Test navigation
api
pwd
# Should show: /home/USER/projects/backend/api

# 6. Test commands
ccode_api       # Direct
tccode_api      # Tmux
tccodep_api     # Tmux + Prime

# 7. Test in launcher
ccl
# Should show "api" in the appropriate folder

# 8. Update help
cchelp_update

# 9. Done!
```

---

### Workflow 3: Working with Multiple Sessions

**Scenario:** Developer needs Claude running in 3 projects: frontend, backend, database.

**Approach A: Using auto_open**

```bash
# 1. Create all sessions at once
auto_open frontend backend database

# Output:
# 🚀 Создание 3 tmux сессий...
# ✅ Сессия 'frontend' создана
# ✅ Сессия 'backend' создана
# ✅ Сессия 'database' создана
#
# 📦 frontend: tmux attach -t frontend
# 📦 backend: tmux attach -t backend
# 📦 database: tmux attach -t database

# 2. Open 3 terminals in VS Code
# Click "+" button three times

# 3. In Terminal 1:
tmux attach -t frontend

# 4. In Terminal 2:
tmux attach -t backend

# 5. In Terminal 3:
tmux attach -t database

# 6. Work in all sessions simultaneously

# 7. When done, detach from each:
# In each terminal: Ctrl+B D

# 8. Later, check status:
tcstatus

# Output:
# 📊 TMUX SESSIONS STATUS:
#   frontend (1 windows, detached)
#   backend (1 windows, detached)
#   database (1 windows, detached)

# 9. Cycle through all:
tcall
# Press Ctrl+B D to move to next

# 10. Cleanup:
ccla
# Select "0" to delete all detached
```

**Approach B: Using ccl three times**

```bash
# 1. Create first session
ccl
# Select: frontend → tmux → ccode
# Attached automatically

# 2. Detach
# Press: Ctrl+B D

# 3. Create second session
ccl
# Select: backend → tmux → ccoder
# Attached automatically

# 4. Detach
# Press: Ctrl+B D

# 5. Create third session
ccl
# Select: database → tmux → ccodep
# Attached automatically

# 6. Now use ccla to switch between them
ccla
# Select session by number or name
```

---

### Workflow 4: Cleaning Up Old Sessions

**Scenario:** After days of work, many detached sessions exist.

**Steps:**

```bash
# 1. Check current sessions
tls

# Output:
# frontend: 1 windows (created Mon Dec  1 10:00:00 2025)
# backend: 1 windows (created Mon Dec  1 10:05:00 2025)
# database: 1 windows (created Mon Dec  1 10:10:00 2025)
# test1: 1 windows (created Sun Nov 30 15:00:00 2025)
# test2: 1 windows (created Sun Nov 30 15:30:00 2025)
# old_project: 1 windows (created Sat Nov 29 09:00:00 2025)

# 2. Use session manager
ccla

# Output:
# Активные сессии:
#   1. frontend     ○ отключён (окон: 1)
#   2. backend      ○ отключён (окон: 1)
#   3. database     ● подключён (окон: 1)
#   4. test1        ○ отключён (окон: 1)
#   5. test2        ○ отключён (окон: 1)
#   6. old_project  ○ отключён (окон: 1)

# 3. Delete individual session
# Input: 4 (test1)
# Select: 2 (delete)
# Confirm: 1 (yes)
# → Returns to menu

# 4. Delete another
# Input: 5 (test2)
# Select: 2 (delete)
# Confirm: 1 (yes)
# → Returns to menu

# 5. Delete remaining old session
# Input: 6 (old_project)
# Select: 2 (delete)
# Confirm: 1 (yes)
# → Returns to menu

# 6. Verify cleanup
# Shows only: frontend, backend, database

# 7. Exit
# Input: q

# Alternative: Delete all detached at once
ccla
# Input: 0
# Shows list of detached sessions
# Confirm: 1
# → All detached sessions deleted
```

---

## Final Checklist for Agent

Before reporting installation as complete, verify:

- [ ] All prerequisite software installed and verified
- [ ] All scripts copied to installation directory
- [ ] All scripts have execute permissions
- [ ] Paths updated if using non-default location
- [ ] Projects added to PROJECTS array
- [ ] Folder organization updated
- [ ] Loader added to ~/.bashrc (no duplicates)
- [ ] No syntax errors in .bashrc
- [ ] Configuration reloaded with `source ~/.bashrc`
- [ ] Success message displayed
- [ ] `cchelp` command works
- [ ] At least 3 project navigation commands tested
- [ ] `ccl` displays menu correctly
- [ ] `ccla` handles empty/populated session lists
- [ ] Created and destroyed at least one tmux session
- [ ] Dynamic commands tested (e.g., `ccode_pm`)
- [ ] Prime automation tested (`ccodep`)
- [ ] Help file generated with `cchelp_update`
- [ ] Documentation provided to user

---

## Support and Maintenance

### Updating the System

When new versions are released:

```bash
# 1. Backup current configuration
cp ~/projects/0_tools/claude_automation/claude_shortcuts.sh ~/claude_shortcuts.sh.backup

# 2. Download new files
cd ~/projects/0_tools/claude_automation
# ... update files ...

# 3. Restore custom projects
# Copy PROJECTS array from backup to new file

# 4. Reload
source ~/.bashrc

# 5. Test
cchelp
ccl
```

### Logging Issues

If experiencing problems:

```bash
# 1. Capture environment
bash --version > debug.log
tmux -V >> debug.log
expect -v >> debug.log
claude --version >> debug.log

# 2. Capture configuration
cat ~/.bashrc | grep -A 10 "Claude" >> debug.log

# 3. Test basic command
cchelp >> debug.log 2>&1

# 4. Test problematic command
YOUR_COMMAND >> debug.log 2>&1

# 5. Share debug.log
```

---

**END OF GUIDE**

Version 1.0 | 2025-12-01 | For Claude Code Automation System v3.7
