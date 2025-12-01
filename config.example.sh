#!/bin/bash

# ═══════════════════════════════════════════════════════
# CONFIGURATION EXAMPLE
# ═══════════════════════════════════════════════════════
# Copy this to config.sh and customize for your setup
#
# cp config.example.sh config.sh
# nano config.sh

# ═══════════════════════════════════════════════════════
# PATHS
# ═══════════════════════════════════════════════════════

# Base directory where your projects are located
# Default: $HOME/projects
export PROJECTS_BASE="$HOME/projects"

# Path to claude_automation directory
# This will be set automatically, but you can override it
# export CLAUDE_AUTOMATION_DIR="$HOME/claude_automation"

# ═══════════════════════════════════════════════════════
# PROJECT DEFINITIONS
# ═══════════════════════════════════════════════════════
# Add your projects here!
#
# Format:
#   ["_shortcode"]="path/relative/to/PROJECTS_BASE"
#
# Example structure:
#   $HOME/projects/
#   ├── my_app/
#   │   ├── frontend/
#   │   └── backend/
#   ├── tools/
#   └── research/
#
# Example configuration:
#
# declare -A PROJECTS=(
#     # Main application
#     ["_app"]="my_app"
#     ["_front"]="my_app/frontend"
#     ["_back"]="my_app/backend"
#
#     # Tools and utilities
#     ["_tools"]="tools"
#
#     # Research projects
#     ["_research"]="research"
# )

# ═══════════════════════════════════════════════════════
# EXAMPLE 1: Web Development Setup
# ═══════════════════════════════════════════════════════
#
# declare -A PROJECTS=(
#     ["_web"]="mywebsite"
#     ["_api"]="mywebsite/api"
#     ["_admin"]="mywebsite/admin"
#     ["_mobile"]="mywebsite/mobile-app"
# )
#
# Usage:
#   web          → cd to mywebsite
#   tccode_api   → tmux + claude in api folder
#   ccl          → interactive launcher

# ═══════════════════════════════════════════════════════
# EXAMPLE 2: Microservices Architecture
# ═══════════════════════════════════════════════════════
#
# declare -A PROJECTS=(
#     ["_auth"]="services/auth-service"
#     ["_user"]="services/user-service"
#     ["_payment"]="services/payment-service"
#     ["_gateway"]="services/api-gateway"
#     ["_monitor"]="services/monitoring"
# )
#
# Usage:
#   tccodep_auth_user_payment   → open 3 services with /prime

# ═══════════════════════════════════════════════════════
# EXAMPLE 3: Data Science / ML Projects
# ═══════════════════════════════════════════════════════
#
# declare -A PROJECTS=(
#     ["_ml"]="machine_learning"
#     ["_data"]="data_analysis"
#     ["_viz"]="visualization"
#     ["_model"]="ml_models"
#     ["_exp"]="experiments"
# )

# ═══════════════════════════════════════════════════════
# EXAMPLE 4: Multi-client Consulting
# ═══════════════════════════════════════════════════════
#
# declare -A PROJECTS=(
#     ["_client1"]="clients/acme_corp"
#     ["_client2"]="clients/techstart_inc"
#     ["_client3"]="clients/bigco"
#     ["_shared"]="shared_tools"
# )

# ═══════════════════════════════════════════════════════
# YOUR PROJECTS - START HERE!
# ═══════════════════════════════════════════════════════

# Uncomment and customize:

# declare -A PROJECTS=(
#     ["_proj1"]="project1"
#     ["_proj2"]="project2"
# )

# ═══════════════════════════════════════════════════════
# ADVANCED OPTIONS
# ═══════════════════════════════════════════════════════

# Default session names when creating multiple sessions
# export DEFAULT_SESSIONS="proj1 proj2"

# Custom tmux configuration
# export TMUX_CONFIG="$HOME/.tmux.conf"

# Claude flags (add your custom flags here)
# export CLAUDE_FLAGS="--dangerously-skip-permissions"
