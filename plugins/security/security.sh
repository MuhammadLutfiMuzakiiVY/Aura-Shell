#!/bin/bash

# 🛡️ Aura-Shell: Cybersecurity Mode
# Unique indicators for VPN, Proxy, and Security tools

function aura_sec_vpn() {
    # Check for common VPN interfaces (tun, tap, ppp, ipsec)
    if ip addr show 2>/dev/null | grep -qE "tun[0-9]|tap[0-9]|ppp[0-9]"; then
        echo -e "${AURA_GREEN}${AURA_VPN_SYMBOL} ON${AURA_RESET}"
    else
        echo -e "${AURA_RED}${AURA_VPN_SYMBOL} OFF${AURA_RESET}"
    fi
}

function aura_sec_proxy() {
    if [[ -n "$http_proxy" ]] || [[ -n "$https_proxy" ]]; then
        echo -e "${AURA_CYAN}${AURA_PROXY_SYMBOL}${AURA_RESET}"
    fi
}

function aura_sec_kali() {
    if [[ -f /etc/os-release ]] && grep -qi "kali" /etc/os-release; then
        echo -e "${AURA_RED}${AURA_SKULL_SYMBOL} KALI${AURA_RESET}"
    fi
}

# Add a help command specifically for security tools
function aura_sec_help() {
    echo -e "${AURA_RED}--- Aura Security Scanner ---${AURA_RESET}"
    echo -e "VPN   : $(aura_sec_vpn)"
    echo -e "Proxy : $(aura_sec_proxy:-None)"
    echo -e "Host  : $(hostname)"
}

alias sec-check='aura_sec_help'
