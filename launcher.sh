#!/bin/bash

# ═══════════════════════════════════════════════════════
# CLAUDE CODE INTERACTIVE LAUNCHER
# ═══════════════════════════════════════════════════════
# Interactive menu for project selection and launch mode

# Find the script directory and source shortcuts
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/claude_shortcuts.sh"

# Colors
BOLD='\033[1m'
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RESET='\033[0m'

# Build numbered project list
declare -a PROJECT_LIST=()
declare -A PROJECT_MAP=()
counter=1

echo ""
echo -e "${BOLD}════════════════════════════════════════════════${RESET}"
echo -e "${BOLD}  🚀 CLAUDE CODE LAUNCHER${RESET}"
echo -e "${BOLD}════════════════════════════════════════════════${RESET}"
echo ""

echo -e "${CYAN}Available projects:${RESET}"
echo ""

for project_code in "${!PROJECTS[@]}"; do
    project_short="${project_code#_}"
    project_path="${PROJECTS[$project_code]}"
    printf "  ${YELLOW}%2d${RESET}. %-10s ${GREEN}%s${RESET}\n" "$counter" "$project_short" "$project_path"
    PROJECT_LIST+=("$project_short")
    PROJECT_MAP["$counter"]="$project_short"
    PROJECT_MAP["$project_short"]="$project_short"
    counter=$((counter + 1))
done
echo ""

echo -e "${BOLD}────────────────────────────────────────────────${RESET}"
echo ""

# Project selection
while true; do
    echo -e "${BOLD}Select project${RESET} (number or code, q=quit):"
    read -p "> " project_input

    # Exit
    if [[ "$project_input" == "q" || "$project_input" == "Q" ]]; then
        echo "Cancelled."
        exit 0
    fi

    # Check if input is valid
    selected_project="${PROJECT_MAP[$project_input]}"

    if [[ -n "$selected_project" ]]; then
        break
    else
        echo -e "${YELLOW}Invalid choice. Try again.${RESET}"
        echo ""
    fi
done

# Get project path and CD into it
project_path="${PROJECTS[_$selected_project]}"
full_path="$PROJECTS_BASE/$project_path"

echo ""
echo -e "${GREEN}✓${RESET} Selected project: ${BOLD}$selected_project${RESET} (${project_path})"
echo -e "${GREEN}✓${RESET} Changing to: ${BOLD}$full_path${RESET}"
cd "$full_path" || exit 1
echo ""
echo -e "${BOLD}════════════════════════════════════════════════${RESET}"
echo ""

# Mode selection - Step 1: tmux or direct?
echo -e "${BOLD}Step 1: Where to launch?${RESET}"
echo ""
echo -e "  ${YELLOW}1${RESET}. Here (direct launch)"
echo -e "  ${YELLOW}2${RESET}. In tmux (background session)"
echo ""

while true; do
    read -p "> " where_input

    case "$where_input" in
        1|direct|here)
            where="direct"
            break
            ;;
        2|tmux|t)
            where="tmux"
            break
            ;;
        q|Q)
            echo "Cancelled."
            exit 0
            ;;
        *)
            echo -e "${YELLOW}Invalid choice. Enter 1, 2 or q.${RESET}"
            ;;
    esac
done

echo ""
echo -e "${GREEN}✓${RESET} Mode: ${BOLD}$where${RESET}"
echo ""
echo -e "${BOLD}════════════════════════════════════════════════${RESET}"
echo ""

# Mode selection - Step 2: which variant?
echo -e "${BOLD}Step 2: Launch variant?${RESET}"
echo ""
echo -e "  ${YELLOW}1${RESET}. ccode   - normal mode"
echo -e "  ${YELLOW}2${RESET}. ccoder  - with --resume"
echo -e "  ${YELLOW}3${RESET}. ccodep  - with automatic /prime"
echo ""

while true; do
    read -p "> " variant_input

    case "$variant_input" in
        1|ccode)
            variant="ccode"
            break
            ;;
        2|ccoder|r|resume)
            variant="ccoder"
            break
            ;;
        3|ccodep|p|prime)
            variant="ccodep"
            break
            ;;
        q|Q)
            echo "Cancelled."
            exit 0
            ;;
        *)
            echo -e "${YELLOW}Invalid choice. Enter 1, 2, 3 or q.${RESET}"
            ;;
    esac
done

echo ""
echo -e "${GREEN}✓${RESET} Variant: ${BOLD}$variant${RESET}"
echo ""

# Combine mode
if [[ "$where" == "tmux" ]]; then
    mode="t${variant}"
else
    mode="$variant"
fi

echo -e "${BOLD}════════════════════════════════════════════════${RESET}"
echo ""
echo -e "${GREEN}✅ Final command: ${BOLD}${mode}_${selected_project}${RESET}"
echo ""

# Launch
if [[ "$where" == "tmux" ]]; then
    echo -e "${CYAN}🚀 Creating tmux session '${selected_project}'...${RESET}"
    echo ""

    # Check if session already exists
    if tmux has-session -t "$selected_project" 2>/dev/null; then
        echo -e "${YELLOW}⚠️  Session '$selected_project' already exists.${RESET}"
        echo ""
        echo "Do you want to:"
        echo -e "  ${YELLOW}1${RESET}. Attach to existing"
        echo -e "  ${YELLOW}2${RESET}. Kill and create new"
        echo -e "  ${YELLOW}3${RESET}. Cancel"
        echo ""
        read -p "> " session_action

        case "$session_action" in
            1)
                echo ""
                echo -e "${GREEN}✓${RESET} Attaching to session '${selected_project}'..."
                exec tmux attach -t "$selected_project"
                ;;
            2)
                tmux kill-session -t "$selected_project" 2>/dev/null
                echo ""
                echo -e "${GREEN}✓${RESET} Old session deleted."
                ;;
            *)
                echo "Cancelled."
                exit 0
                ;;
        esac
    fi

    # Create new session based on variant
    if [[ "$variant" == "ccode" ]]; then
        tmux new-session -d -s "$selected_project" -c "$full_path" "claude --dangerously-skip-permissions"
    elif [[ "$variant" == "ccoder" ]]; then
        tmux new-session -d -s "$selected_project" -c "$full_path" "claude --dangerously-skip-permissions --resume"
    elif [[ "$variant" == "ccodep" ]]; then
        tmux new-session -d -s "$selected_project" -c "$full_path" "expect -c '
            spawn claude --dangerously-skip-permissions
            expect {
                -re \"Try.*\r\" {
                    send \"/prime\r\"
                    interact
                }
            }
        '"
    fi

    echo ""
    echo -e "${GREEN}✅ Session '${selected_project}' created!${RESET}"
    echo -e "${GREEN}🔗 Attaching...${RESET}"
    echo ""

    exec tmux attach -t "$selected_project"

else
    # Direct launch (ccode, ccoder, ccodep)
    echo -e "${CYAN}🚀 Launching ${variant} in project ${selected_project}...${RESET}"
    echo ""

    if [[ "$variant" == "ccode" ]]; then
        exec claude --dangerously-skip-permissions
    elif [[ "$variant" == "ccoder" ]]; then
        exec claude --dangerously-skip-permissions --resume
    elif [[ "$variant" == "ccodep" ]]; then
        exec expect -c "
            spawn claude --dangerously-skip-permissions
            expect {
                -re \"Try.*\r\" {
                    send \"/prime\r\"
                    interact
                }
            }
        "
    fi
fi
