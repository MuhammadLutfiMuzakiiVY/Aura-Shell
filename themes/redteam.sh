#!/bin/bash

# ☠ Aura-Shell: Red Team Mode Theme
# Designed for Stealth and Security Analysis

function aura_build_redteam_prompt() {
    local EXIT_CODE=$?
    local PROMPT=""
    
    # Red Team Identity
    PROMPT+="\n${AURA_RED}${AURA_SKULL_SYMBOL} op_aura ${AURA_RESET}"
    
    # Path
    PROMPT+="${AURA_GRAY}at ${AURA_BOLD}${AURA_RED}$(aura_get_cwd)${AURA_RESET} "
    
    # Git
    local git_info=$(aura_git_info)
    [[ -n "$git_info" ]] && PROMPT+="${git_info} "

    # Exit Status
    if [ $EXIT_CODE -eq 0 ]; then
        PROMPT+="${AURA_RED}󰗠${AURA_RESET}"
    else
        PROMPT+="${AURA_BOLD}${AURA_RED}󱈸${AURA_RESET}"
    fi

    PROMPT+="\n${AURA_BLOOD}#${AURA_RED}#${AURA_GOLD}# ${AURA_RESET}"
    
    PS1="$PROMPT"
}

function redteam_on() {
    PROMPT_COMMAND=aura_build_redteam_prompt
    echo -e "${AURA_RED}Red Team Mode: ACTIVE. Stay covert.${AURA_RESET}"
}

function redteam_off() {
    PROMPT_COMMAND=aura_build_prompt
    echo -e "${AURA_CYAN}Neon Mode: RESTORED.${AURA_RESET}"
}

alias red-mode='redteam_on'
alias neon-mode='redteam_off'
