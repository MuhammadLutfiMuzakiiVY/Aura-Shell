#!/bin/bash

# 🛡️ Aura-Shell: Security Risk Detector

function aura_security_preexec() {
    local cmd="$BASH_COMMAND"
    
    # Critical Risk Patterns
    if [[ "$cmd" =~ "rm -rf /" ]] || [[ "$cmd" =~ "rm -rf *" ]] || [[ "$cmd" =~ "> /dev/sda" ]] || \
       [[ "$cmd" =~ "chmod -R 777" ]] || [[ "$cmd" =~ "dd if=" ]] || [[ "$cmd" =~ "mkfs." ]]; then
        echo -e "\n${AURA_BG_RED}${AURA_WHITE}${AURA_BOLD} 🛡️ AURA CORE PROTECTION 🛡️ ${AURA_RESET}"
        echo -e "${AURA_RED}DESTRICTIVE COMMAND DETECTED:${AURA_RESET} ${AURA_BOLD}$cmd${AURA_RESET}"
        echo -e "${AURA_YELLOW}This operation could compromise or destroy your system.${AURA_RESET}"
        echo -ne "${AURA_CYAN}Type 'CONFIRM-ACTION' to proceed: ${AURA_RESET}"
        read -r confirmation
        if [[ "$confirmation" != "CONFIRM-ACTION" ]]; then
            echo -e "${AURA_GREEN}Safeguard Enforced. Operation aborted.${AURA_RESET}"
            kill -SIGINT $$
        fi
    fi
}

# This will be integrated into the DEBUG trap in aura.sh
