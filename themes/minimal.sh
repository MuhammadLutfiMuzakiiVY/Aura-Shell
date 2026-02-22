#!/bin/bash

# 🌌 Aura-Shell Theme: Minimal
# Aesthetic: Clean, Monochromatic

export AURA_CYAN='\[\e[0m\]'
export AURA_MAGENTA='\[\e[0m\]'
export AURA_PURPLE='\[\e[0m\]'
export AURA_BLUE='\[\e[0m\]'
export AURA_ORANGE='\[\e[0m\]'

# Minimalist override
function aura_render_prompt() {
    local EXIT_CODE=$?
    PS1="${AURA_BOLD}${PWD/#$HOME/\~}${AURA_RESET} ❯ "
}
