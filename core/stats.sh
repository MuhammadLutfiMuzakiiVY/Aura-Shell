#!/bin/bash

# 📊 Aura-Shell: Session Analytics

AURA_STATS_FILE="/tmp/aura-stats-$USER-$(date +%Y-%m-%d)"

function aura_stats_track() {
    local cmd="$1"
    # Simple log of commands
    echo "$cmd" >> "$AURA_STATS_FILE"
}

function aura_stats_show() {
    if [[ ! -f "$AURA_STATS_FILE" ]]; then
        echo "No stats for today yet."
        return
    fi

    local total_cmds=$(wc -l < "$AURA_STATS_FILE")
    local top_cmd=$(sort "$AURA_STATS_FILE" | uniq -c | sort -nr | head -n1 | awk '{$1=""; print $0}')
    
    echo -e "${AURA_MAGENTA}--- 📊 Aura Session Report ---${AURA_RESET}"
    echo -e "${AURA_CYAN}Date:${AURA_RESET} $(date +%Y-%m-%d)"
    echo -e "${AURA_CYAN}Total Commands:${AURA_RESET} ${AURA_BOLD}${total_cmds}${AURA_RESET}"
    echo -e "${AURA_CYAN}Top Velocity:${AURA_RESET}${AURA_YELLOW}${top_cmd}${AURA_RESET}"
    echo -e "${AURA_MAGENTA}------------------------------${AURA_RESET}"
}

function aura_insight() {
    echo -e "${AURA_TRUE_PURPLE}--- 🧠 Aura Workflow Insight ---${AURA_RESET}"
    local git_count=$(grep -c "git" "$AURA_STATS_FILE" 2>/dev/null || echo 0)
    local sudo_count=$(grep -c "sudo" "$AURA_STATS_FILE" 2>/dev/null || echo 0)
    
    echo -e "🔹 Git Activity: ${AURA_GREEN}${git_count}${AURA_RESET} commands today."
    echo -e "🔹 Privileged actions: ${AURA_RED}${sudo_count}${AURA_RESET} sudo calls."
    
    if [[ $git_count -gt 20 ]]; then
        echo -e "💡 TIP: You are very active on Git. Consider using 'aura alias' for 'git commit -m'!"
    fi
}

alias stats='aura_stats_show'
alias insight='aura_insight'
