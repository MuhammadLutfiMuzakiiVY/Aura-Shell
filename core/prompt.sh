#!/bin/bash

function aura_render_prompt() {
    local EXIT_CODE=$?
    local PROMPT=""
    local status_icon=""
    local accent="$AURA_TRUE_CYAN"
    local aura_icon="⚡"
    local aura_name="aura"
    local prompt_char="❯"
    
    local anim_frame=$(aura_get_anim)
    [[ $EXIT_CODE -ne 0 ]] && { status_icon="${AURA_RED}✘ ${AURA_RESET}"; accent="${AURA_RED}"; }

    # Contexts
    if aura_is_root; then aura_icon="☠"; aura_name="root"; prompt_char="#"; fi
    if aura_is_recon_mode; then 
        accent="${AURA_RED}"; aura_icon="🎯"; aura_name="recon"
        [[ $EXIT_CODE -eq 0 ]] && status_icon="${AURA_HACKER}󰒃 ${AURA_RESET}"
    fi

    # 🌈 Live Reactive Colors & Context
    local git_conflict=$(aura_is_git_conflict)
    [[ -n "$git_conflict" ]] && accent="${AURA_RED}"

    local time_now=$(date +%H:%M:%S)
    local venv=$(aura_get_venv)
    local runtime=$(aura_runtime_detect)
    local git_info=$(aura_git_info)
    local cloud_ctx=$(aura_get_cloud_context)
    local jobs=$(aura_get_jobs)
    local duration="${AURA_DURATION_COLOR:-$AURA_GRAY}${AURA_LAST_CMD_DURATION}${AURA_RESET}"
    
    # Mood Switcher
    if [[ "$AURA_MOOD" == "focus" ]]; then
        PS1="${accent}${aura_icon}${AURA_RESET} ${AURA_BLUE}$(aura_get_path_limit)${AURA_RESET} ${accent}${prompt_char}${AURA_RESET} "
        return
    fi

    local layout=$(aura_get_layout)
    case "$layout" in
        "compact")
            PROMPT+="${venv}${accent}${anim_frame} ${aura_icon}${AURA_RESET} ${AURA_BLUE}$(aura_get_path_limit)${AURA_RESET} "
            [[ -n "$git_info" ]] && PROMPT+="${AURA_GREEN}(${git_info})${AURA_RESET} "
            [[ -n "$git_conflict" ]] && PROMPT+="${git_conflict} "
            PROMPT+="${status_icon}${accent}${prompt_char}${AURA_RESET} "
            ;;

        "classic"|*) 
            # Elite Clean Layout
            local user_info="${AURA_TRUE_CYAN}$(aura_get_user_host)${AURA_RESET}"
            local path_info="${AURA_BLUE}$(aura_get_path_limit)${AURA_RESET}"
            
            # Metadata assembly
            local meta=""
            [[ -n "$git_info" ]] && meta+=" ${AURA_GREEN} ${git_info}${AURA_RESET}"
            [[ -n "$git_conflict" ]] && meta+=" ${git_conflict}"
            [[ -n "$runtime" ]] && meta+=" ${AURA_GRAY}󰚀 ${runtime}${AURA_RESET}"
            [[ -n "$cloud_ctx" ]] && meta+=" ${cloud_ctx}"
            
            if declare -f aura_k8s_info >/dev/null; then
                local k8s_info=$(aura_k8s_info); [[ -n "$k8s_info" ]] && meta+=" ${k8s_info}"
            fi
            
            # Line 1: ╭── user @ host ── path [git] [runtime]
            local line1="${AURA_TRUE_PURPLE}╭─${AURA_RESET} ${user_info} ${AURA_GRAY}󰇙${AURA_RESET} ${path_info}${meta}"
            
            # Right Side Widgets: [jobs] [latency] [network] [ram] [duration] [time]
            local network=$(aura_sec_network)
            local latency=$(aura_get_latency)
            local ram=$(aura_get_ram)
            local right_side="${jobs} ${AURA_GRAY}${latency} ${network} ${ram} ${duration}${AURA_RESET} ${AURA_GRAY}${time_now}${AURA_RESET}"
            
            # Line 2: ╰── ⚡ aura ❯
            local line2_left="${AURA_TRUE_PURPLE}╰─${AURA_RESET} ${accent}${anim_frame}${AURA_RESET} ${accent}${aura_icon} ${aura_name}${AURA_RESET} ${accent}${prompt_char}${AURA_RESET} ${status_icon}"
            
            local clean_left=$(aura_strip_ansi "$line2_left")
            local clean_right=$(aura_strip_ansi "$right_side")
            local cols=$(tput cols 2>/dev/null || echo 80)
            local pad_len=$((cols - ${#clean_left} - ${#clean_right} - 1))
            local padding=""
            [[ $pad_len -gt 0 ]] && padding=$(printf '%*s' "$pad_len")

            PROMPT+="\n${venv}${line1}\n${line2_left}${padding}${right_side} "
            ;;
    esac
    PS1="$PROMPT"
}

# Helper for clean user display
function user_clean() {
    echo -e "${USER}@$(hostname)"
}


PROMPT_COMMAND=aura_render_prompt
