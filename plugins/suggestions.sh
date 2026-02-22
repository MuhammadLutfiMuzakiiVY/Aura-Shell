#!/bin/bash

# 🧠 Aura-Shell: Advanced Suggestion Engine v2

function aura_suggest() {
    local cmd="$1"
    [[ -z "$cmd" ]] && return

    # Smart detection based on history and common tools
    case "$cmd" in
        "git") echo -e "${AURA_GRAY}(💡 hint: status | commit -m | push)${AURA_RESET}" ;;
        "docker") echo -e "${AURA_GRAY}(💡 hint: ps -a | images | stop)${AURA_RESET}" ;;
        "npm"|"yarn") echo -e "${AURA_GRAY}(💡 hint: install | start | run dev)${AURA_RESET}" ;;
        "kubectl"|"k8s") echo -e "${AURA_GRAY}(💡 hint: get pods | describe | logs)${AURA_RESET}" ;;
        "python"|"py") echo -e "${AURA_GRAY}(💡 hint: -m venv | install -r)${AURA_RESET}" ;;
        "aura") echo -e "${AURA_GRAY}(💡 hint: theme | db | help)${AURA_RESET}" ;;
    esac
}

function aura_show_suggestion() {
    # Get the last command from history
    local last_cmd=$(history 1 | sed 's/^[ ]*[0-9]*[ ]*//')
    local first_word=$(echo "$last_cmd" | awk '{print $1}')
    aura_suggest "$first_word"
}

# Alias for manual invoke
alias hint='aura_show_suggestion'
