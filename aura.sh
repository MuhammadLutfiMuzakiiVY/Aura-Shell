#!/bin/bash

# 🌌 Aura-Shell: The Modern Bash Framework
# Version: 0.3.0

AURA_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# --- Shell Enhancements ---
shopt -s histappend
PROMPT_COMMAND="history -a; history -n; $PROMPT_COMMAND"
export AURA_START_TIME=$(date +%s)

# --- Configuration (User can override these in .bashrc) ---

: "${AURA_THEME:=cyber}"
: "${AURA_PROMPT_STYLE:=compact}"
: "${AURA_PLUGINS:=(git node security help)}"

# --- Load Core ---
source "$AURA_DIR/core/colors.sh"
source "$AURA_DIR/core/utils.sh"
source "$AURA_DIR/core/alias.sh"
source "$AURA_DIR/core/duration.sh"
source "$AURA_DIR/core/security.sh"
source "$AURA_DIR/core/stats.sh"
source "$AURA_DIR/core/prompt.sh"

# --- Shell Enhancements Hooks ---
# 1. Start timer before each command
# 2. Check for security risks
# 3. Track command stats
trap 'aura_duration_start; aura_security_preexec; aura_stats_track "$BASH_COMMAND"' DEBUG

# PROMPT_COMMAND handles end-of-command logic
PROMPT_COMMAND="aura_duration_end; $PROMPT_COMMAND"

# --- Plugin Loader ---

for plugin in "${AURA_PLUGINS[@]}"; do
    # Search for plugin.sh in plugins/name/
    if [ -f "$AURA_DIR/plugins/$plugin/$plugin.sh" ]; then
        source "$AURA_DIR/plugins/$plugin/$plugin.sh"
    elif [ -f "$AURA_DIR/plugins/$plugin.sh" ]; then
        source "$AURA_DIR/plugins/$plugin.sh"
    fi
done

# --- Extended Alias Logic ---
function aura() {
    case "$1" in
        "theme")
            if [ -n "$2" ] && [ -f "$AURA_DIR/themes/$2.sh" ]; then
                export AURA_THEME="$2"
                # Update .bashrc permanently
                sed -i "s/export AURA_THEME=\".*\"/export AURA_THEME=\"$2\"/" "$HOME/.bashrc" 2>/dev/null
                source "$AURA_DIR/themes/$2.sh"
                echo -e "${AURA_TRUE_CYAN}Theme switched to: $2${AURA_RESET}"
            else
                echo "Usage: aura theme <classic|cyber|minimal|hacker|rounded>"
            fi
            ;;
        "blur")
            echo -e "${AURA_TRUE_PURPLE}--- 🖼️ How to enable Terminal Blur ---${AURA_RESET}"
            echo -e "1. ${AURA_BOLD}Windows Terminal${AURA_RESET}: Settings > Profiles > Appearance > Use Acrylic material (On)"
            echo -e "2. ${AURA_BOLD}VS Code (Integrated)${AURA_RESET}: Install 'Vibrancy Continued' extension."
            echo -e "3. ${AURA_BOLD}Linux (KDE/GNOME)${AURA_RESET}: Settings > Profiles > Appearance > Background Transparency + Blur."
            ;;
        "mood")
            if [[ "$2" == "focus" ]] || [[ "$2" == "pro" ]]; then
                export AURA_MOOD="$2"
                sed -i "s/export AURA_MOOD=\".*\"/export AURA_MOOD=\"$2\"/" "$HOME/.bashrc" 2>/dev/null
                echo -e "${AURA_TRUE_CYAN}Aura Mood set to: $2${AURA_RESET}"
            else
                echo "Usage: aura mood <focus|pro>"
            fi
            ;;
        "snapshot")
            echo -e "${AURA_TRUE_PURPLE}--- 📦 Aura Project Snapshot ---${AURA_RESET}"
            echo -e "${AURA_CYAN}Path:${AURA_RESET} $(pwd)"
            echo -ne "${AURA_CYAN}Git:${AURA_RESET} "; aura_git_info
            echo -ne "${AURA_CYAN}Stack:${AURA_RESET} "; aura_runtime_detect
            [[ -n "$AWS_PROFILE" ]] && echo -e "${AURA_CYAN}Cloud:${AURA_RESET} AWS ($AWS_PROFILE)"
            ;;
        "focus")
            local mins=${2:-25}
            echo -e "${AURA_TRUE_GOLD}⏳ Pomodoro focus started for ${mins}m. Go code!${AURA_RESET}"
            (sleep $((mins * 60)) && echo -e "\n${AURA_BG_GOLD}${AURA_BLACK} 🔔 Time is up! Take a break. ${AURA_RESET}") & disown
            ;;
        "insight") aura_insight ;;
        "alias") shift; aura_add_alias "$@" ;;
        "help") aura_help ;;
        "db") aura_dashboard ;;
        *) echo "Aura-Shell v0.9.0: Unknown command '$1'. Try 'aura help'." ;;
    esac
}

# --- Load Theme ---
if [ -f "$AURA_DIR/themes/$AURA_THEME.sh" ]; then
    source "$AURA_DIR/themes/$AURA_THEME.sh"
fi

# Load startup dashboard logic if exists
[ -f "$AURA_DIR/core/dashboard.sh" ] && source "$AURA_DIR/core/dashboard.sh"

# Greeting
[[ $- == *i* ]] && [ -f "$AURA_DIR/core/dashboard.sh" ] && aura_dashboard
