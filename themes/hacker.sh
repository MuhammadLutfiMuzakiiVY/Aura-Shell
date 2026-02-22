#!/bin/bash

# 🌌 Aura-Shell Theme: Hacker Green
# Aesthetic: Terminal 1990s, Matrix

export AURA_CYAN="$AURA_HACKER"
export AURA_MAGENTA="$AURA_HACKER"
export AURA_PURPLE="$AURA_HACKER"
export AURA_BOLD='\[\e[1;32m\]'

function aura_render_prompt() {
    local EXIT_CODE=$?
    PS1="${AURA_HACKER}[$(date +%H:%M:%S)] ${AURA_BOLD}root@aura-shell:${AURA_RESET}${AURA_HACKER}$(aura_get_cwd)# ${AURA_RESET}"
}
