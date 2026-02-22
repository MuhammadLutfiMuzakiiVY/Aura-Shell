#!/bin/bash

# Aura-Shell Help System (Modular)

function aura_help() {
    echo -e "${AURA_MAGENTA}--- Aura-Shell v0.3.0 Help ---${AURA_RESET}"
    echo -e "${AURA_BOLD}Commands:${AURA_RESET}"
    echo -e "  ${AURA_CYAN}aura db${AURA_RESET}        : Interactive dashboard"
    echo -e "  ${AURA_CYAN}aura alias k=v${AURA_RESET} : Permanent alias system"
    echo -e "  ${AURA_CYAN}sysmon${AURA_RESET}         : System monitor"
    echo -e "  ${AURA_CYAN}red-mode${AURA_RESET}       : Red Team security theme"
    echo -e "  ${AURA_CYAN}aura theme <T>${AURA_RESET} : Switch theme (cyber, classic, rounded, hacker)"
    echo -e "  ${AURA_CYAN}aura blur${AURA_RESET}      : Get instructions for Terminal Blur/Acrylic effects"
    echo -e "  ${AURA_CYAN}aura help${AURA_RESET}      : Show this menu"
    echo ""
    echo -e "${AURA_BOLD}Config (~/.bashrc):${AURA_RESET}"
    echo -e "  AURA_THEME        : cyber, minimal, hacker"
    echo -e "  AURA_PROMPT_STYLE : multiline, compact"
}
