#!/bin/bash

# Aura-Shell Alias System

AURA_ALIAS_FILE="$HOME/.aura_aliases"
touch "$AURA_ALIAS_FILE"

function aura_load_aliases() {
    source "$AURA_ALIAS_FILE"
}

function aura_add_alias() {
    if [[ $# -lt 1 ]]; then
        echo "Usage: aura alias name=\"command\""
        return
    fi
    
    echo "alias $1" >> "$AURA_ALIAS_FILE"
    alias $1
    echo -e "${AURA_GREEN}Alias added and saved!${AURA_RESET}"
}

# Auto-load on startup
aura_load_aliases
