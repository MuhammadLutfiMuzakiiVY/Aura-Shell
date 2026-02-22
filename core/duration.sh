#!/bin/bash

# ⏱️ Aura-Shell: Command Duration Engine

function aura_duration_start() {
    export AURA_CMD_START_TIME=$(date +%s%3N)
}

function aura_duration_end() {
    if [[ -n "$AURA_CMD_START_TIME" ]]; then
        local end_time=$(date +%s%3N)
        local diff=$((end_time - AURA_CMD_START_TIME))
        
        # Format output
        if [[ $diff -ge 1000 ]]; then
            local seconds=$((diff / 1000))
            local millis=$((diff % 1000))
            export AURA_LAST_CMD_DURATION="${seconds}.${millis}s"
        else
            export AURA_LAST_CMD_DURATION="${diff}ms"
        fi
        
        # Highlight if slow (> 3s)
        if [[ $diff -gt 3000 ]]; then
            export AURA_DURATION_COLOR="$AURA_YELLOW"
        else
            export AURA_DURATION_COLOR="$AURA_GRAY"
        fi
    fi
}

# Hook into DEBUG trap and PROMPT_COMMAND
# Note: aura.sh will handle the traps to avoid conflicts
