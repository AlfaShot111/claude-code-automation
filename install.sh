#!/bin/bash

# ═══════════════════════════════════════════════════════
# CLAUDE CODE AUTOMATION INSTALLER
# ═══════════════════════════════════════════════════════

set -e

# Colors
BOLD='\033[1m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
RESET='\033[0m'

echo ""
echo -e "${BOLD}════════════════════════════════════════════════${RESET}"
echo -e "${BOLD}  🚀 CLAUDE CODE AUTOMATION INSTALLER${RESET}"
echo -e "${BOLD}════════════════════════════════════════════════${RESET}"
echo ""

# ═══════════════════════════════════════════════════════
# STEP 1: Check prerequisites
# ═══════════════════════════════════════════════════════

echo -e "${CYAN}Step 1: Checking prerequisites...${RESET}"
echo ""

# Check for bash
if [ -z "$BASH_VERSION" ]; then
    echo -e "${RED}✗${RESET} Bash is required but not found"
    exit 1
fi
echo -e "${GREEN}✓${RESET} Bash: $BASH_VERSION"

# Check for tmux
if ! command -v tmux &> /dev/null; then
    echo -e "${RED}✗${RESET} tmux is not installed"
    echo ""
    echo "Install tmux:"
    echo "  Ubuntu/Debian: sudo apt install tmux"
    echo "  macOS:         brew install tmux"
    exit 1
fi
echo -e "${GREEN}✓${RESET} tmux: $(tmux -V)"

# Check for expect (optional but recommended)
if ! command -v expect &> /dev/null; then
    echo -e "${YELLOW}⚠${RESET} expect is not installed (optional, needed for ccodep)"
    echo "  Install: sudo apt install expect"
else
    echo -e "${GREEN}✓${RESET} expect: installed"
fi

# Check for claude
if ! command -v claude &> /dev/null; then
    echo -e "${YELLOW}⚠${RESET} claude CLI is not installed"
    echo ""
    echo "Install Claude CLI:"
    echo "  npm install -g @anthropic-ai/claude-code"
    echo ""
    read -p "Continue anyway? (y/N): " continue_without_claude
    if [[ ! "$continue_without_claude" =~ ^[Yy]$ ]]; then
        exit 1
    fi
else
    echo -e "${GREEN}✓${RESET} claude: installed"
fi

echo ""

# ═══════════════════════════════════════════════════════
# STEP 2: Choose installation directory
# ═══════════════════════════════════════════════════════

echo -e "${CYAN}Step 2: Choose installation directory${RESET}"
echo ""

DEFAULT_INSTALL_DIR="$HOME/claude_automation"
echo -e "Default: ${BOLD}$DEFAULT_INSTALL_DIR${RESET}"
echo ""
read -p "Installation directory (press Enter for default): " INSTALL_DIR
INSTALL_DIR="${INSTALL_DIR:-$DEFAULT_INSTALL_DIR}"

# Expand ~ to home directory
INSTALL_DIR="${INSTALL_DIR/#\~/$HOME}"

echo ""
echo -e "${GREEN}✓${RESET} Installation directory: ${BOLD}$INSTALL_DIR${RESET}"
echo ""

# Check if directory exists
if [ -d "$INSTALL_DIR" ]; then
    echo -e "${YELLOW}⚠${RESET} Directory already exists!"
    echo ""
    read -p "Overwrite existing installation? (y/N): " overwrite
    if [[ ! "$overwrite" =~ ^[Yy]$ ]]; then
        echo "Installation cancelled."
        exit 0
    fi
    echo ""
    echo -e "${YELLOW}Removing existing directory...${RESET}"
    rm -rf "$INSTALL_DIR"
fi

# ═══════════════════════════════════════════════════════
# STEP 3: Copy files
# ═══════════════════════════════════════════════════════

echo -e "${CYAN}Step 3: Installing files...${RESET}"
echo ""

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Create installation directory
mkdir -p "$INSTALL_DIR"
echo -e "${GREEN}✓${RESET} Created directory: $INSTALL_DIR"

# Copy main files
cp "$SCRIPT_DIR/claude_shortcuts.sh" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/claude_shortcuts.sh"
echo -e "${GREEN}✓${RESET} Installed: claude_shortcuts.sh"

cp "$SCRIPT_DIR/launcher.sh" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/launcher.sh"
echo -e "${GREEN}✓${RESET} Installed: launcher.sh"

cp "$SCRIPT_DIR/attach_session.sh" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/attach_session.sh"
echo -e "${GREEN}✓${RESET} Installed: attach_session.sh"

cp "$SCRIPT_DIR/auto_open_sessions.sh" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/auto_open_sessions.sh"
echo -e "${GREEN}✓${RESET} Installed: auto_open_sessions.sh"

# Copy example config
if [ -f "$SCRIPT_DIR/config.example.sh" ]; then
    cp "$SCRIPT_DIR/config.example.sh" "$INSTALL_DIR/"
    echo -e "${GREEN}✓${RESET} Installed: config.example.sh"
fi

# Copy README if exists
if [ -f "$SCRIPT_DIR/README.md" ]; then
    cp "$SCRIPT_DIR/README.md" "$INSTALL_DIR/"
    echo -e "${GREEN}✓${RESET} Installed: README.md"
fi

echo ""

# ═══════════════════════════════════════════════════════
# STEP 4: Configure bashrc
# ═══════════════════════════════════════════════════════

echo -e "${CYAN}Step 4: Configuring ~/.bashrc${RESET}"
echo ""

BASHRC_LINE="[ -f \"$INSTALL_DIR/claude_shortcuts.sh\" ] && source \"$INSTALL_DIR/claude_shortcuts.sh\""

# Check if already in bashrc
if grep -q "claude_shortcuts.sh" "$HOME/.bashrc" 2>/dev/null; then
    echo -e "${YELLOW}⚠${RESET} ~/.bashrc already contains claude_shortcuts reference"
    echo ""
    read -p "Update the path? (y/N): " update_bashrc
    if [[ "$update_bashrc" =~ ^[Yy]$ ]]; then
        # Remove old entries
        sed -i '/claude_shortcuts.sh/d' "$HOME/.bashrc"
        # Add new entry
        echo "" >> "$HOME/.bashrc"
        echo "# Claude Code Automation" >> "$HOME/.bashrc"
        echo "$BASHRC_LINE" >> "$HOME/.bashrc"
        echo -e "${GREEN}✓${RESET} Updated ~/.bashrc"
    else
        echo -e "${YELLOW}⚠${RESET} Skipped ~/.bashrc update"
    fi
else
    echo "" >> "$HOME/.bashrc"
    echo "# Claude Code Automation" >> "$HOME/.bashrc"
    echo "$BASHRC_LINE" >> "$HOME/.bashrc"
    echo -e "${GREEN}✓${RESET} Added to ~/.bashrc"
fi

echo ""

# ═══════════════════════════════════════════════════════
# STEP 5: Configure projects
# ═══════════════════════════════════════════════════════

echo -e "${CYAN}Step 5: Project configuration${RESET}"
echo ""

echo "Would you like to:"
echo "  1. Configure projects now (interactive)"
echo "  2. Configure projects later (manual)"
echo ""
read -p "Choice (1/2): " config_choice

if [[ "$config_choice" == "1" ]]; then
    echo ""
    read -p "Projects base directory [$HOME/projects]: " projects_base
    projects_base="${projects_base:-$HOME/projects}"

    # Create config.sh
    cat > "$INSTALL_DIR/config.sh" << EOF
#!/bin/bash
# Auto-generated configuration
export PROJECTS_BASE="$projects_base"

declare -A PROJECTS=(
    # Add your projects here
    # Example:
    # ["_myapp"]="myapp"
)
EOF

    echo -e "${GREEN}✓${RESET} Created config.sh"
    echo ""
    echo -e "${YELLOW}⚠${RESET} Edit $INSTALL_DIR/config.sh to add your projects"
else
    echo ""
    echo -e "${YELLOW}⚠${RESET} Copy and edit the example config:"
    echo "  cp $INSTALL_DIR/config.example.sh $INSTALL_DIR/config.sh"
    echo "  nano $INSTALL_DIR/config.sh"
fi

echo ""

# ═══════════════════════════════════════════════════════
# DONE!
# ═══════════════════════════════════════════════════════

echo -e "${BOLD}════════════════════════════════════════════════${RESET}"
echo -e "${GREEN}✅ Installation complete!${RESET}"
echo -e "${BOLD}════════════════════════════════════════════════${RESET}"
echo ""

echo "Next steps:"
echo ""
echo "1. Reload your shell configuration:"
echo -e "   ${BOLD}source ~/.bashrc${RESET}"
echo ""
echo "2. Configure your projects:"
echo -e "   ${BOLD}nano $INSTALL_DIR/config.sh${RESET}"
echo ""
echo "3. Try the interactive launcher:"
echo -e "   ${BOLD}ccl${RESET}"
echo ""
echo "4. Get help:"
echo -e "   ${BOLD}cchelp${RESET}"
echo ""

echo -e "${CYAN}Quick start commands:${RESET}"
echo "  ccl           - Create new session (interactive)"
echo "  ccla          - Manage existing sessions"
echo "  ccode         - Launch Claude in current directory"
echo "  tccode        - Launch Claude in tmux"
echo ""

echo -e "${BOLD}════════════════════════════════════════════════${RESET}"
echo ""

# Offer to reload bashrc now
read -p "Reload ~/.bashrc now? (Y/n): " reload_now
if [[ ! "$reload_now" =~ ^[Nn]$ ]]; then
    echo ""
    echo "Reloading ~/.bashrc..."
    # Can't source in subshell, so print instruction
    echo ""
    echo -e "${YELLOW}Please run this command manually:${RESET}"
    echo -e "${BOLD}source ~/.bashrc${RESET}"
    echo ""
fi
