#!/bin/bash

# Aura-Shell Neon Theme
# A Cyberpunk/Neon aesthetic for Bash

function aura_build_prompt() {
    local EXIT_CODE=$?
    local PROMPT=""
    
    # User / Host Segment
    PROMPT+="${AURA_BOLD}${AURA_MAGENTA}🌌 aura ${AURA_RESET}"
    
    # Path Segment
    PROMPT+="${AURA_CYAN}in ${AURA_BOLD}$(aura_get_cwd)${AURA_RESET} "
    
    # Git Segment
    local git_info=$(aura_git_info)
    if [[ -n "$git_info" ]]; then
        PROMPT+="on ${git_info} "
    fi

    # Plugins Segment
    if declare -f aura_node_info > /dev/null; then
        local node_info=$(aura_node_info)
        [[ -n "$node_info" ]] && PROMPT+="${node_info} "
    fi

    # K8s / DevOps Segment
    if declare -f aura_k8s_info > /dev/null; then
        local k8s_info=$(aura_k8s_info)
        [[ -n "$k8s_info" ]] && PROMPT+="${k8s_info} "
    fi
    
    # Status Indicator
    if [ $EXIT_CODE -eq 0 ]; then
        PROMPT+="${AURA_GREEN}${AURA_CHECK_SYMBOL}${AURA_RESET}"
    else
        PROMPT+="${AURA_MAGENTA}${AURA_X_SYMBOL}${AURA_RESET}"
    fi

    # AI Suggestion Segment
    if declare -f aura_show_suggestion > /dev/null; then
        local suggestion=$(aura_show_suggestion)
        [[ -n "$suggestion" ]] && PROMPT+=" ${suggestion}"
    fi

    # New line and prompt character
    PROMPT+="\n${AURA_MAGENTA}❯${AURA_CYAN}❯${AURA_PURPLE}❯${AURA_RESET} "
    
    PS1="$PROMPT"
}

# Register the prompt
PROMPT_COMMAND=aura_build_prompt
