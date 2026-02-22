#!/bin/bash

# Async state files
AURA_CACHE_DIR="/tmp/aura-shell-cache-$USER"
mkdir -p "$AURA_CACHE_DIR"

function aura_git_info_async() {
    if ! aura_is_git; then
        echo "" > "$AURA_CACHE_DIR/git_status"
        return
    fi

    # Run git status in background
    (
        local branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
        local status=$(git status --porcelain 2>/dev/null)
        local color="$AURA_GREEN"
        local state=""

        if [[ -n "$status" ]]; then
            color="$AURA_YELLOW"
            state=" ●"
        fi

        echo -e "${color}${AURA_GIT_SYMBOL} ${branch}${state}${AURA_RESET}" > "$AURA_CACHE_DIR/git_status"
    ) & disown
}

function aura_git_info() {
    # Trigger async update
    aura_git_info_async
    
    # Read from cache
    if [ -f "$AURA_CACHE_DIR/git_status" ]; then
        cat "$AURA_CACHE_DIR/git_status"
    fi
}
