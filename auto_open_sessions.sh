#!/bin/bash

# ═══════════════════════════════════════════════════════
# AUTO OPEN CLAUDE SESSIONS SCRIPT
# ═══════════════════════════════════════════════════════
# Automatically creates tmux sessions for multiple projects

# Find the script directory and source shortcuts
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/claude_shortcuts.sh"

# Array of projects to open
SESSIONS=("$@")

# If no arguments passed, show usage
if [ ${#SESSIONS[@]} -eq 0 ]; then
    echo "Usage: auto_open <project1> <project2> ..."
    echo ""
    echo "Example:"
    echo "  auto_open app1 app2 api"
    echo ""
    echo "Available projects:"
    for project_code in "${!PROJECTS[@]}"; do
        project_short="${project_code#_}"
        project_path="${PROJECTS[$project_code]}"
        printf "  %-10s %s\n" "$project_short" "$project_path"
    done
    exit 1
fi

echo "🚀 Creating ${#SESSIONS[@]} tmux sessions..."
echo ""

# Create all sessions
for session_code in "${SESSIONS[@]}"; do
    project_path="${PROJECTS[_$session_code]}"

    if [[ -z "$project_path" ]]; then
        echo "⚠️  Unknown project: $session_code"
        continue
    fi

    target_dir="$PROJECTS_BASE/$project_path"

    # Check if session already exists
    if tmux has-session -t "$session_code" 2>/dev/null; then
        echo "ℹ️  Session '$session_code' already exists"
    else
        # Create detached session
        tmux new-session -d -s "$session_code" -c "$target_dir" "claude --dangerously-skip-permissions"
        echo "✅ Session '$session_code' created ($project_path)"
    fi
done

echo ""
echo "📊 Active sessions:"
tmux list-sessions 2>/dev/null || echo "❌ No active sessions"

echo ""
echo "════════════════════════════════════════════════"
echo "📱 ATTACH TO SESSIONS"
echo "════════════════════════════════════════════════"
echo ""
echo "Open new terminal for each session and run:"
echo ""

# Generate attach commands
for session_code in "${SESSIONS[@]}"; do
    if tmux has-session -t "$session_code" 2>/dev/null; then
        echo "  📦 $session_code: tmux attach -t $session_code"
    fi
done

echo ""
echo "────────────────────────────────────────────────"
echo "💡 Quick way:"
echo "   1. Open new terminal"
echo "   2. Copy command above"
echo "   3. Paste and run"
echo "   4. Repeat for other sessions"
echo ""
echo "════════════════════════════════════════════════"
