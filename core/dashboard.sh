#!/bin/bash

# 🖥️ Aura-Shell Dashboard & System Monitor

function aura_sys_info() {
    echo -e "${AURA_BOLD}${AURA_CYAN}--- System Monitor ---${AURA_RESET}"
    
    # Simple cross-platform load info (works in Git Bash/WSL)
    if command -v uptime >/dev/null; then
        echo -e "${AURA_YELLOW}Uptime:${AURA_RESET} $(uptime | sed 's/.*up \([^,]*\), .*/\1/')"
    fi

    # Memory (Rough estimate for Bash)
    if [ -f /proc/meminfo ]; then
        local mem_total=$(grep MemTotal /proc/meminfo | awk '{print $2}')
        local mem_free=$(grep MemFree /proc/meminfo | awk '{print $2}')
        local mem_used=$(( (mem_total - mem_free) / 1024 ))
        echo -e "${AURA_YELLOW}Memory Used:${AURA_RESET} ${mem_used} MB"
    fi

    echo -e "${AURA_YELLOW}User:${AURA_RESET} $USER @ $(hostname)"
    echo -e "${AURA_YELLOW}Shell:${AURA_RESET} Bash $BASH_VERSION"
    echo -e "${AURA_CYAN}----------------------${AURA_RESET}"
}

function aura_dashboard() {
    clear
    echo -e "${AURA_TRUE_PURPLE}"
    echo "  ╔══════════════════════════════════════════════╗"
    echo "  ║      🌌 A U R A - S H E L L  v 0.9.0       ║"
    echo "  ╚══════════════════════════════════════════════╝"
    echo -e "${AURA_RESET}"
    
    echo -e "${AURA_WHITE}Welcome back, ${AURA_BOLD}${AURA_TRUE_CYAN}$USER${AURA_RESET}!"
    echo ""
    
    aura_sys_info
    
    # Security & Network Info
    echo ""
    echo -e "${AURA_RED}Security & Network:${AURA_RESET}"
    echo -e "  📡 VPN: $(ip addr show 2>/dev/null | grep -qE 'tun[0-9]|tap[0-9]|ppp[0-9]' && echo -e "${AURA_GREEN}ACTIVE" || echo -e "${AURA_GRAY}INACTIVE")${AURA_RESET}"
    echo -e "  🌐 Root: $(aura_is_root && echo -e "${AURA_RED}YES (Careful!)" || echo -e "${AURA_GREEN}NO")${AURA_RESET}"
    
    echo ""
    echo -e "${AURA_PURPLE}Session Stats:${AURA_RESET}"
    echo -e "  🚀 Commands run  : ${AURA_BOLD}$(wc -l < "$AURA_STATS_FILE" 2>/dev/null || echo "0")${AURA_RESET}"
    echo -e "  ⏰ Session time  : ${AURA_BOLD}$(aura_get_session_duration)${AURA_RESET}"
    echo ""
    echo -e "${AURA_GRAY}Type 'aura help' for commands or just start coding.${AURA_RESET}"
    echo ""
}

alias aura-db='aura_dashboard'
alias sysmon='aura_sys_info'
