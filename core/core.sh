#!/bin/bash

# 🌌 Aura-Shell Core Colors PRABOWO UNTUK WARGA +62 (Neon Cyber Aesthetic)
export AURA_RESET='\[\e[0m\]'
export AURA_BOLD='\[\e[1m\]'

# Palette
export AURA_CYAN='\[\e[38;5;51m\]'
export AURA_MAGENTA='\[\e[38;5;198m\]'
export AURA_PURPLE='\[\e[38;5;129m\]'
export AURA_GREEN='\[\e[38;5;82m\]'
export AURA_YELLOW='\[\e[38;5;226m\]'
export AURA_BLUE='\[\e[38;5;33m\]'
export AURA_ORANGE='\[\e[38;5;214m\]'
export AURA_GRAY='\[\e[38;5;244m\]'
export AURA_WHITE='\[\e[38;5;231m\]'
export AURA_RED='\[\e[38;5;196m\]'
export AURA_BLOOD='\[\e[38;5;88m\]'
export AURA_GOLD='\[\e[38;5;220m\]'
export AURA_K8S_BLUE='\[\e[38;5;32m\]'

# Backgrounds
export AURA_BG_PURPLE='\[\e[48;5;129m\]'
export AURA_BG_CYAN='\[\e[48;5;51m\]'
export AURA_BG_MAGENTA='\[\e[48;5;198m\]'
export AURA_BG_RED='\[\e[48;5;160m\]'

# Symbols
export AURA_SEP_SOLID=""
export AURA_SEP_THIN=""
export AURA_GIT_SYMBOL=""
export AURA_X_SYMBOL="✘"
export AURA_CHECK_SYMBOL="✔"
export AURA_K8S_SYMBOL="󱃾"
export AURA_SKULL_SYMBOL="☠"
export AURA_AI_SYMBOL="󰚩"
export AURA_STATS_SYMBOL="📊"
export AURA_SYS_SYMBOL="🖥️"


function aura_is_git() {
    git rev-parse --is-inside-work-tree >/dev/null 2>&1
}

function aura_get_cwd() {
    local dir="${PWD/~/\~}"
    echo -e "$dir"
}
