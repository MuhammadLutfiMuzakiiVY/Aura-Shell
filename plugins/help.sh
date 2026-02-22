#!/bin/bash

# Aura-Shell Help System

function aura_help() {
    echo -e "${AURA_MAGENTA}--- Aura-Shell Help ---${AURA_RESET}"
    echo -e "${AURA_BOLD}Commands:${AURA_RESET}"
    echo -e "  ${AURA_CYAN}aura-db${AURA_RESET}   : Show the main interactive dashboard"
    echo -e "  ${AURA_CYAN}sysmon${AURA_RESET}    : View system performance and stats"
    echo -e "  ${AURA_CYAN}red-mode${AURA_RESET}  : Switch to Red Team / Stealth theme"
    echo -e "  ${AURA_CYAN}neon-mode${AURA_RESET} : Switch to the default Neon Cyber theme"
    echo -e "  ${AURA_CYAN}aura help${AURA_RESET} : Show this menu"
    echo ""
    echo -e "${AURA_BOLD}Features:${AURA_RESET}"
    echo -e "  - ${AURA_GREEN}Async Git${AURA_RESET} : Prompt stays fast even in huge repos"
    echo -e "  - ${AURA_GREEN}AI Ready${AURA_RESET}  : Intelligent command suggestions"
    echo -e "  - ${AURA_GREEN}K8s Context${AURA_RESET}: Kubernetes awareness built-in"
    echo ""
    echo -e "${AURA_PURPLE}Vibe code. Stay neon.${AURA_RESET}"
}

# Alias 'aura' to help if no args provided
function aura() {
    if [[ $# -eq 0 ]] || [[ "$1" == "help" ]]; then
        aura_help
    else
        echo "Aura-Shell: Unknown command '$1'. Try 'aura help'."
    fi
}
