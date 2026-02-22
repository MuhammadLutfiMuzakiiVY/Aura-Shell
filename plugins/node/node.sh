#!/bin/bash

# Node Version Plugin for Aura-Shell

function aura_node_info() {
    if [[ -f "package.json" ]] || [[ -d "node_modules" ]]; then
        if command -v node >/dev/null 2>&1; then
            echo -e "${AURA_GREEN}󰎙 $(node -v)${AURA_RESET}"
        fi
    fi
}
