#!/bin/bash

# ═══════════════════════════════════════════════════════
# CLAUDE CODE SESSION MANAGER
# ═══════════════════════════════════════════════════════
# Manage existing tmux sessions

# Find the script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Colors
BOLD='\033[1m'
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
RESET='\033[0m'

# Main menu loop
while true; do
    echo ""
    echo -e "${BOLD}════════════════════════════════════════════════${RESET}"
    echo -e "${BOLD}  📦 TMUX SESSION MANAGER${RESET}"
    echo -e "${BOLD}════════════════════════════════════════════════${RESET}"
    echo ""

    # Get list of tmux sessions
    sessions=$(tmux list-sessions -F "#{session_name}" 2>/dev/null)

    if [ -z "$sessions" ]; then
        echo -e "${YELLOW}⚠️  No active tmux sessions${RESET}"
        echo ""
        echo "Create new session with: ${BOLD}ccl${RESET}"
        echo ""
        exit 0
    fi

    # Display sessions with numbers
    declare -a SESSION_LIST=()
    declare -A SESSION_MAP=()
    counter=1

    echo -e "${CYAN}Active sessions:${RESET}"
    echo ""

    while IFS= read -r session; do
        # Get session info
        session_windows=$(tmux list-windows -t "$session" 2>/dev/null | wc -l)
        session_attached=$(tmux list-sessions -F "#{session_name} #{session_attached}" 2>/dev/null | grep "^$session " | awk '{print $2}')

        # Status indicator
        if [ "$session_attached" == "1" ]; then
            status_color="${GREEN}"
            status_text="● attached"
        else
            status_color="${YELLOW}"
            status_text="○ detached"
        fi

        printf "  ${YELLOW}%2d${RESET}. %-15s ${status_color}%s${RESET} (windows: %s)\n" "$counter" "$session" "$status_text" "$session_windows"

        SESSION_LIST+=("$session")
        SESSION_MAP["$counter"]="$session"
        SESSION_MAP["$session"]="$session"
        counter=$((counter + 1))
    done <<< "$sessions"

    echo ""
    echo -e "${BOLD}────────────────────────────────────────────────${RESET}"
    echo ""

    # Count detached sessions
    detached_count=$(tmux list-sessions -F "#{session_name} #{session_attached}" 2>/dev/null | grep " 0$" | wc -l)

    # Session selection
    if [ "$detached_count" -gt 0 ]; then
        echo -e "${BOLD}Select session${RESET} (number/name, ${GREEN}n${RESET}=create new, ${RED}0${RESET}=delete all detached, q=quit):"
    else
        echo -e "${BOLD}Select session${RESET} (number/name, ${GREEN}n${RESET}=create new, q=quit):"
    fi
    read -p "> " session_input

    # Exit
    if [[ "$session_input" == "q" || "$session_input" == "Q" ]]; then
        echo "Cancelled."
        exit 0
    fi

    # Create new session - launch ccl
    if [[ "$session_input" == "n" || "$session_input" == "N" || "$session_input" == "new" ]]; then
        echo ""
        echo -e "${GREEN}🚀 Launching new session creator...${RESET}"
        echo ""
        exec "$SCRIPT_DIR/launcher.sh"
    fi

    # Delete all detached sessions
    if [[ "$session_input" == "0" ]]; then
        if [ "$detached_count" -eq 0 ]; then
            echo -e "${YELLOW}⚠️  No detached sessions to delete.${RESET}"
            echo ""
            sleep 1
            continue
        fi

        echo ""
        echo -e "${RED}⚠️  WARNING: ALL detached sessions will be deleted!${RESET}"
        echo ""

        # Show detached sessions
        echo -e "${CYAN}Detached sessions (${detached_count}):${RESET}"
        tmux list-sessions -F "#{session_name} #{session_attached}" 2>/dev/null | grep " 0$" | while read session_name attached; do
            echo "  • $session_name"
        done
        echo ""

        echo -e "Delete all detached sessions?"
        echo -e "  ${YELLOW}1${RESET}. Yes, delete all ($detached_count sessions)"
        echo -e "  ${YELLOW}2${RESET}. No, cancel (back to menu)"
        echo ""
        read -p "> " confirm_all

        case "$confirm_all" in
            1|y|yes)
                echo ""
                deleted_count=0
                tmux list-sessions -F "#{session_name} #{session_attached}" 2>/dev/null | grep " 0$" | while read session_name attached; do
                    tmux kill-session -t "$session_name" 2>/dev/null && echo "  ✓ Deleted: $session_name"
                    deleted_count=$((deleted_count + 1))
                done
                echo ""
                echo -e "${GREEN}✓${RESET} Deleted detached sessions: $detached_count"
                echo ""
                sleep 2
                # Return to main menu
                continue
                ;;
            2|n|no|*)
                echo ""
                echo -e "${YELLOW}Cancelled. Returning to menu...${RESET}"
                sleep 1
                # Return to main menu
                continue
                ;;
        esac
    fi

    # Check if input is valid
    selected_session="${SESSION_MAP[$session_input]}"

    if [[ -z "$selected_session" ]]; then
        echo -e "${YELLOW}⚠️  Invalid choice. Try again.${RESET}"
        continue
    fi

    echo ""
    echo -e "${GREEN}✓${RESET} Selected session: ${BOLD}$selected_session${RESET}"
    echo ""
    echo -e "${BOLD}════════════════════════════════════════════════${RESET}"
    echo ""

    # Action selection
    echo -e "${BOLD}What to do with session '$selected_session'?${RESET}"
    echo ""
    echo -e "  ${GREEN}1${RESET}. Attach"
    echo -e "  ${RED}2${RESET}. Delete"
    echo -e "  ${YELLOW}3${RESET}. Cancel (back to menu)"
    echo ""

    while true; do
        read -p "> " action_input

        case "$action_input" in
            1|a|attach)
                echo ""
                echo -e "${GREEN}🔗 Attaching to session '$selected_session'...${RESET}"
                echo ""
                exec tmux attach -t "$selected_session"
                ;;
            2|d|delete|kill)
                echo ""
                echo -e "${RED}⚠️  WARNING: Deleting session will terminate all processes!${RESET}"
                echo ""
                echo -e "Delete session '${BOLD}$selected_session${RESET}'?"
                echo -e "  ${YELLOW}1${RESET}. Yes, delete"
                echo -e "  ${YELLOW}2${RESET}. No, cancel (back to menu)"
                echo ""
                read -p "> " confirm_input

                case "$confirm_input" in
                    1|y|yes)
                        tmux kill-session -t "$selected_session" 2>/dev/null
                        echo ""
                        echo -e "${GREEN}✓${RESET} Session '$selected_session' deleted."
                        echo ""
                        sleep 1
                        # Return to main menu
                        break 2
                        ;;
                    2|n|no|*)
                        echo ""
                        echo -e "${YELLOW}Cancelled. Returning to menu...${RESET}"
                        sleep 1
                        # Return to main menu
                        break 2
                        ;;
                esac
                ;;
            3|c|cancel|back)
                echo ""
                echo -e "${YELLOW}Returning to menu...${RESET}"
                sleep 0.5
                # Return to main menu
                break 2
                ;;
            q|Q)
                echo "Exit."
                exit 0
                ;;
            *)
                echo -e "${YELLOW}⚠️  Invalid choice. Enter 1, 2, 3 or q.${RESET}"
                ;;
        esac
    done
done
