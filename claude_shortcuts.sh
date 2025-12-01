#!/bin/bash

# ═══════════════════════════════════════════════════════
# CLAUDE + TMUX SHORTCUTS v4.0 - TEMPLATE
# ═══════════════════════════════════════════════════════
# Template version for public distribution
# Repository: [Add your repo URL here]
# ═══════════════════════════════════════════════════════

# Enable alias expansion in non-interactive shells
shopt -s expand_aliases

# ═══════════════════════════════════════════════════════
# CONFIGURATION
# ═══════════════════════════════════════════════════════

# Base directory for your projects
# IMPORTANT: Change this to your projects directory!
PROJECTS_BASE="${PROJECTS_BASE:-$HOME/projects}"

# Path to this script's directory (for tools)
CLAUDE_AUTOMATION_DIR="${CLAUDE_AUTOMATION_DIR:-$(dirname "${BASH_SOURCE[0]}")}"

# ═══════════════════════════════════════════════════════
# PROJECT MAPPINGS
# ═══════════════════════════════════════════════════════
# Add your projects here!
# Format: ["shortcode"]="relative/path/from/PROJECTS_BASE"
#
# Example:
#   ["_myapp"]="myapp"
#   ["_api"]="myapp/api"
#   ["_web"]="myapp/web"

declare -A PROJECTS=(
    # ─── Example Projects ─────────────────────────────
    # Uncomment and modify these examples:

    # ["_app1"]="my_app_1"
    # ["_app2"]="my_app_2"
    # ["_api"]="backend/api"
    # ["_web"]="frontend/web"

    # ─── ADD YOUR PROJECTS HERE ───────────────────────
    # ["_proj1"]="path/to/project1"
    # ["_proj2"]="path/to/project2"
)

# ═══════════════════════════════════════════════════════
# HELP GENERATION (COMPACT & MOBILE-FRIENDLY)
# ═══════════════════════════════════════════════════════

_generate_help() {
    cat <<'HELP_HEADER'
════════════════════════════════════════════════
  CLAUDE & TMUX COMMANDS (v4.0)
════════════════════════════════════════════════

CD В ПРОЕКТ:
HELP_HEADER

    # List all configured projects
    echo ""
    echo "Configured projects:"
    for project_code in "${!PROJECTS[@]}"; do
        project_short="${project_code#_}"
        project_path="${PROJECTS[$project_code]}"
        printf "  %-6s %s\n" "$project_short" "$project_path"
    done

    cat <<'HELP_MIDDLE'

  (works with _ or without: app1, _app1)

────────────────────────────────────────────────

CLAUDE (current folder):
  ccode     claude
  ccoder    claude --resume
  ccodep    claude + /prime (expect)

CLAUDE + TMUX:
  tccode    tmux + claude
  tccoder   tmux + claude --resume
  tccodep   tmux + claude + /prime (auto)

CLAUDE + PROJECT (add suffix):
  ccode_app1    claude in app1
  ccoder_app2   claude --resume in app2
  ccodep_api    claude + /prime in api
  tccode_web    tmux + claude in web
  tccodep_app1  tmux + claude + /prime in app1

────────────────────────────────────────────────

MULTIPLE SESSIONS:
  tccode_app1_app2      # 2 windows: app1 + app2
  tccoder_api_web       # Resume in 2 projects
  tccodep_app1_app2_api # Prime in 3 projects (auto)

  Any combination of projects!
  Format: t{base}_{proj1}_{proj2}...

────────────────────────────────────────────────

SESSION MANAGEMENT:
  ccl                🚀 Interactive launcher (create new)
  ccla               📦 Session manager (n=new, 0=delete all detached)
  auto_open app1 app2  Create sessions app1, app2
  tcall              Cycle through all sessions (Ctrl+B D = next)
  tcstatus           Brief status
  tclist             Detailed info

────────────────────────────────────────────────

TMUX:
  ta       attach to last
  tad      attach + detach others
  tls      list sessions
  tn NAME  new session
  tk NAME  kill session
  tka      kill ALL (careful!)

INSIDE TMUX:
  Ctrl+B D  detach (session lives)
  Ctrl+B S  list sessions
  Ctrl+B W  list windows
  Ctrl+B [  scroll mode (Q=exit)

────────────────────────────────────────────────

TEMPLATE VERSION v4.0:
  ✅ Universal paths (no hardcoded /home/user/)
  ✅ Environment variables support
  ✅ Easy project configuration
  ✅ Example projects included
  ✅ Ready for customization

════════════════════════════════════════════════
HELP_MIDDLE
}

# ═══════════════════════════════════════════════════════
# CD TO PROJECT
# ═══════════════════════════════════════════════════════

for project_code in "${!PROJECTS[@]}"; do
    project_short="${project_code#_}"
    project_path="${PROJECTS[$project_code]}"

    # Use PROJECTS_BASE instead of hardcoded path
    eval "alias $project_short='cd \"$PROJECTS_BASE/$project_path\"'"
    eval "alias $project_code='cd \"$PROJECTS_BASE/$project_path\"'"
done

# ═══════════════════════════════════════════════════════
# CLAUDE SHORTCUTS (current dir)
# ═══════════════════════════════════════════════════════

alias ccode='claude --dangerously-skip-permissions'
alias ccoder='claude --dangerously-skip-permissions --resume'

# tccode/tccoder: Simple tmux aliases
alias tccode='tmux new-session -s "$(basename "$PWD")" "claude --dangerously-skip-permissions"'
alias tccoder='tmux new-session -s "$(basename "$PWD")" "claude --dangerously-skip-permissions --resume"'

# ═══════════════════════════════════════════════════════
# PRIME AUTOMATION
# ═══════════════════════════════════════════════════════

# ccodep: Send /prime using expect (fixed version without exp_continue)
# Research: use interact to pass control back to user after sending /prime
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

# tccodep: Create session, send /prime via tmux send-keys
# Research: needs 3s delay + double Enter (first for autocomplete, second to execute)
tccodep() {
    local session_name="$(basename "$PWD")"

    # Create detached tmux session with Claude
    tmux new-session -d -s "$session_name" "claude --dangerously-skip-permissions" 2>/dev/null || \
        tmux new-window -t "$session_name" "claude --dangerously-skip-permissions"

    # Wait for Claude to fully initialize (research shows 3s is minimum safe delay)
    sleep 3

    # Send /prime command (triggers autocomplete)
    tmux send-keys -t "$session_name" '/prime' C-m

    # Wait for autocomplete to appear
    sleep 0.5

    # Press Enter to execute the command
    tmux send-keys -t "$session_name" C-m

    # Attach to session
    tmux attach-session -t "$session_name"
}

# ═══════════════════════════════════════════════════════
# TMUX SHORTCUTS
# ═══════════════════════════════════════════════════════

alias ta='tmux attach-session'
alias tad='tmux attach-session -d'
alias tls='tmux list-sessions'
alias tn='tmux new-session -s'
alias tk='tmux kill-session -t'
alias tka='tmux kill-server'

# ═══════════════════════════════════════════════════════
# MULTI-SESSION MANAGEMENT
# ═══════════════════════════════════════════════════════

# Cycle through all tmux sessions (interactive)
tcall() {
    if ! tmux list-sessions &>/dev/null; then
        echo "No active tmux sessions"
        return 1
    fi

    local sessions=($(tmux list-sessions -F '#S' | sort))

    echo "Cycling through ${#sessions[@]} sessions"
    echo "   (Press Ctrl+B D to move to next session)"
    echo ""

    for session in "${sessions[@]}"; do
        echo "Attaching to: $session"
        tmux attach-session -t "$session"
    done

    echo "All sessions visited"
}

# Show brief status of all sessions
tcstatus() {
    if ! tmux list-sessions &>/dev/null; then
        echo "No active tmux sessions"
        return 1
    fi

    echo "TMUX SESSIONS STATUS:"
    echo ""
    tmux list-sessions -F "  #{session_name} (#{session_windows} windows, #{?session_attached,attached,detached})"
}

# Show detailed session info
tclist() {
    if ! tmux list-sessions &>/dev/null; then
        echo "No active tmux sessions"
        return 1
    fi

    echo "DETAILED TMUX SESSIONS:"
    echo ""
    tmux list-sessions
}

# ═══════════════════════════════════════════════════════
# SMART COMMAND HANDLER
# ═══════════════════════════════════════════════════════

command_not_found_handle() {
    local cmd="$1"
    shift

    # Pattern: t{ccode|ccoder|ccodep}_{proj1}_{proj2}_{proj3}...
    if [[ $cmd =~ ^t(ccode|ccoder|ccodep)_([a-z_]+)$ ]]; then
        local base_cmd="${BASH_REMATCH[1]}"
        local projects_str="${BASH_REMATCH[2]}"

        # Split projects by underscore
        IFS='_' read -ra projects <<< "$projects_str"

        # Determine command
        local claude_cmd="claude --dangerously-skip-permissions"
        local use_prime=false

        case "$base_cmd" in
            ccode)  ;;
            ccoder) claude_cmd="$claude_cmd --resume" ;;
            ccodep) use_prime=true ;;
        esac

        # Open windows for each project
        local session_name="${projects[0]}"
        local first_project="${PROJECTS[_${projects[0]}]}"

        if [[ -z "$first_project" ]]; then
            echo "Unknown project: ${projects[0]}"
            return 127
        fi

        local first_dir="$PROJECTS_BASE/$first_project"

        echo "Opening multi-session: ${projects[*]}"
        echo "   Base: $base_cmd"
        echo ""

        # Create session with first project
        tmux new-session -d -s "$session_name" -c "$first_dir" "$claude_cmd"

        # Send /prime if needed (for first window)
        if $use_prime; then
            sleep 3
            tmux send-keys -t "$session_name:0" '/prime' C-m
            sleep 0.5
            tmux send-keys -t "$session_name:0" C-m
        fi

        echo "Window 0: ${projects[0]} ($base_cmd)"

        # Add windows for remaining projects
        for ((i=1; i<${#projects[@]}; i++)); do
            local proj="${projects[$i]}"
            local proj_path="${PROJECTS[_$proj]}"

            if [[ -z "$proj_path" ]]; then
                echo "Skipping unknown project: $proj"
                continue
            fi

            local proj_dir="$PROJECTS_BASE/$proj_path"
            tmux new-window -t "$session_name:$i" -c "$proj_dir" "$claude_cmd"

            # Send /prime if needed (for each window)
            if $use_prime; then
                sleep 3
                tmux send-keys -t "$session_name:$i" '/prime' C-m
                sleep 0.5
                tmux send-keys -t "$session_name:$i" C-m
            fi

            echo "Window $i: $proj ($base_cmd)"
        done

        echo ""
        echo "Attaching to session: $session_name"
        tmux attach-session -t "$session_name"

        return 0
    fi

    # Pattern: {ccode|ccoder|ccodep}_{project}
    if [[ $cmd =~ ^(ccode|ccoder|ccodep)_([a-z]+)$ ]]; then
        local base_cmd="${BASH_REMATCH[1]}"
        local project="${BASH_REMATCH[2]}"
        local project_path="${PROJECTS[_$project]}"

        if [[ -z "$project_path" ]]; then
            echo "Unknown project: $project"
            return 127
        fi

        local target_dir="$PROJECTS_BASE/$project_path"

        case "$base_cmd" in
            ccode)
                (cd "$target_dir" && claude --dangerously-skip-permissions)
                ;;
            ccoder)
                (cd "$target_dir" && claude --dangerously-skip-permissions --resume)
                ;;
            ccodep)
                # Use expect to send /prime
                (cd "$target_dir" && ccodep)
                ;;
        esac

        return 0
    fi

    # Pattern: t{ccode|ccoder|ccodep}_{project}
    if [[ $cmd =~ ^t(ccode|ccoder|ccodep)_([a-z]+)$ ]]; then
        local base_cmd="${BASH_REMATCH[1]}"
        local project="${BASH_REMATCH[2]}"
        local project_path="${PROJECTS[_$project]}"

        if [[ -z "$project_path" ]]; then
            echo "Unknown project: $project"
            return 127
        fi

        local target_dir="$PROJECTS_BASE/$project_path"

        case "$base_cmd" in
            ccode)
                tmux new-session -s "$project" -c "$target_dir" "claude --dangerously-skip-permissions"
                ;;
            ccoder)
                tmux new-session -s "$project" -c "$target_dir" "claude --dangerously-skip-permissions --resume"
                ;;
            ccodep)
                # Create session with /prime automation
                tmux new-session -d -s "$project" -c "$target_dir" "claude --dangerously-skip-permissions"
                sleep 3
                tmux send-keys -t "$project" '/prime' C-m
                sleep 0.5
                tmux send-keys -t "$project" C-m
                tmux attach-session -t "$project"
                ;;
        esac

        return 0
    fi

    # Default behavior: command not found
    echo "bash: $cmd: command not found"
    return 127
}

# ═══════════════════════════════════════════════════════
# AUTO OPEN SESSIONS
# ═══════════════════════════════════════════════════════

# Auto open multiple tmux sessions
auto_open() {
    bash "$CLAUDE_AUTOMATION_DIR/auto_open_sessions.sh" "$@"
}

# Interactive launcher
alias ccl="$CLAUDE_AUTOMATION_DIR/launcher.sh"

# Session manager (attach to existing sessions)
alias ccla="$CLAUDE_AUTOMATION_DIR/attach_session.sh"

# ═══════════════════════════════════════════════════════
# HELP COMMANDS
# ═══════════════════════════════════════════════════════

# Help command (reads from file or generates)
cchelp() {
    if [[ -f "$CLAUDE_AUTOMATION_DIR/commands.txt" ]]; then
        cat "$CLAUDE_AUTOMATION_DIR/commands.txt"
    else
        _generate_help
    fi
}

# Update commands.txt file
cchelp_update() {
    local help_file="$CLAUDE_AUTOMATION_DIR/commands.txt"
    _generate_help > "$help_file"
    echo "Updated $help_file"
}

# ═══════════════════════════════════════════════════════
# STARTUP MESSAGE
# ═══════════════════════════════════════════════════════

echo "Claude shortcuts loaded (v4.0 - ${#PROJECTS[@]} projects). Type 'cchelp' for help."
