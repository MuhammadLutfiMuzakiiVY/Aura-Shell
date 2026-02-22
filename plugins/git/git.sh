#!/bin/bash

# Advanced Async Git for Aura-Shell
AURA_GIT_CACHE_DIR="/tmp/aura-shell-git-$USER"
mkdir -p "$AURA_GIT_CACHE_DIR"

function aura_is_git() {
    git rev-parse --is-inside-work-tree >/dev/null 2>&1
}

function aura_git_async_check() {
    if ! aura_is_git; then
        echo "" > "$AURA_GIT_CACHE_DIR/status"
        return
    fi

    (
        local branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
        local status_output=$(git status --porcelain -b 2>/dev/null)
        
        # Dirty Status
        local modified_count=$(echo "$status_output" | grep -v "^##" | wc -l)
        local dirty=""
        if [[ $modified_count -gt 0 ]]; then
            dirty=" ${AURA_RED}✗${modified_count}${AURA_RESET}"
        else
            dirty=" ${AURA_GREEN}✓${AURA_RESET}"
        fi
        
        # Ahead/Behind
        local ahead_behind=""
        local ab_text=$(echo "$status_output" | head -n1)
        if [[ "$ab_text" == *"ahead"* ]]; then
            local ahead=$(echo "$ab_text" | grep -o "ahead [0-9]*" | awk '{print $2}')
            ahead_behind=" ${AURA_CYAN}↑${ahead}${AURA_RESET}"
        fi
        if [[ "$ab_text" == *"behind"* ]]; then
            local behind=$(echo "$ab_text" | grep -o "behind [0-9]*" | awk '{print $2}')
            ahead_behind+=" ${AURA_RED}↓${behind}${AURA_RESET}"
        fi

        local stash_count=$(git stash list 2>/dev/null | wc -l)
        local stash=""
        [[ $stash_count -gt 0 ]] && stash=" ${AURA_PURPLE}📦${stash_count}${AURA_RESET}"

        echo -e "${branch}${dirty}${ahead_behind}${stash}" > "$AURA_GIT_CACHE_DIR/status"
    ) & disown
}

function aura_git_info() {
    aura_git_async_check
    [[ -f "$AURA_GIT_CACHE_DIR/status" ]] && cat "$AURA_GIT_CACHE_DIR/status"
}
