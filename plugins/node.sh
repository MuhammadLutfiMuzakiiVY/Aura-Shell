#!/bin/bash

# Node Version Plugin for Aura-Shell

function aura_node_info() {
    if [[ -f "package.json" ]] || [[ -d "node_modules" ]]; then
        local version=$(node -v 2>/dev/null)
        if [[ $? -eq 0 ]]; then
            echo -e "${AURA_GREEN}󰎙 ${version}${AURA_RESET} "
        fi
    fi
}
