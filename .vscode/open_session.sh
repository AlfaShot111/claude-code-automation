#!/bin/bash
# Simple wrapper to attach to tmux session from VS Code

SESSION="$1"

if [ -z "$SESSION" ]; then
    echo "Usage: $0 <session_name>"
    echo ""
    echo "Available sessions:"
    tmux list-sessions 2>/dev/null || echo "No active sessions"
    exit 1
fi

if tmux has-session -t "$SESSION" 2>/dev/null; then
    echo "Attaching to session: $SESSION"
    exec tmux attach -t "$SESSION"
else
    echo "Session '$SESSION' not found"
    echo ""
    echo "Create it with:"
    echo "  auto_open $SESSION"
    echo "  or: ccl"
    exit 1
fi
