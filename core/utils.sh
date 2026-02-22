#!/bin/bash

function aura_is_root() {
    [[ $EUID -eq 0 ]]
}

function aura_get_cwd() {
    local dir="${PWD/#$HOME/\~}"
    # Adaptive Directory Compression
    if [[ ${#dir} -gt 30 ]] && [[ "$AURA_COMPRESS_PATH" != "false" ]]; then
        # Matches: ~/p/backend/api/src
        dir=$(echo "$dir" | sed -E 's|([^/])[^/]*/|\1/|g')
    fi
    echo -e "$dir"
}

function aura_runtime_detect() {
    local runtime=""
    if [[ -f "package.json" ]] && command -v node >/dev/null; then
        runtime="[node $(node -v | cut -d'v' -f2)]"
    elif [[ -f "requirements.txt" ]] && command -v python >/dev/null; then
        runtime="[py $(python -V 2>&1 | awk '{print $2}')]"
    elif [[ -f "go.mod" ]] && command -v go >/dev/null; then
        runtime="[go $(go version | awk '{print $3}' | cut -d'o' -f2)]"
    elif [[ -f "Cargo.toml" ]] && command -v rustc >/dev/null; then
        runtime="[rust $(rustc --version | awk '{print $2}')]"
    fi
    # Docker context
    if [[ -f "Dockerfile" ]] || [[ -f "docker-compose.yml" ]]; then
        if command -v docker >/dev/null 2>&1; then
             runtime="${runtime} [docker]"
        fi
    fi
    [[ -n "$runtime" ]] && echo -e "${AURA_ORANGE}${runtime}${AURA_RESET}"
}

function aura_get_layout() {
    local cols=$(tput cols 2>/dev/null || echo 80)
    if [[ $cols -lt 60 ]]; then
        echo "compact"
    else
        echo "$AURA_PROMPT_STYLE"
    fi
}

function aura_get_user_host() {
    local color="$AURA_MAGENTA"
    local user="$USER"
    if aura_is_root; then 
        color="$AURA_RED"
        user="root"
    fi
    
    # 🔥 Remote SSH Awareness
    if [[ -n "$SSH_CONNECTION" ]] || [[ -n "$SSH_CLIENT" ]]; then
        color="$AURA_ORANGE"
        echo -e "${color}${user}@$(hostname) [REMOTE 🌐]${AURA_RESET}"
    else
        echo -e "${color}${user}@$(hostname)${AURA_RESET}"
    fi
}

function aura_get_path_limit() {
    local dir=$(aura_get_cwd)
    local max_depth=${AURA_PATH_DEPTH:-3}
    # Intelligent Directory Compression (Depth based)
    if [[ "$AURA_COMPRESS_PATH" == "extreme" ]]; then
         echo -e "$dir" | awk -F/ '{if (NF>'"$max_depth"') {for (i=1; i<=NF-'"$max_depth"'; i++) printf "%s/", substr($i,1,1); for (i=NF-'"$max_depth"'+1; i<NF; i++) printf "%s/", $i; print $NF} else print $0}'
    else
        echo -e "$dir"
    fi
}


function aura_get_sys_load() {
    if [ -f /proc/loadavg ]; then
        echo -e "${AURA_GRAY}$(awk '{print $1}' /proc/loadavg)${AURA_RESET}"
    fi
}

function aura_get_ram() {
    if [ -f /proc/meminfo ]; then
        local total=$(grep MemTotal /proc/meminfo | awk '{print $2}')
        local free=$(grep MemFree /proc/meminfo | awk '{print $2}')
        local used_pct=$(( (total - free) * 100 / total ))
        local color="$AURA_GREEN"
        [[ $used_pct -gt 70 ]] && color="$AURA_YELLOW"
        [[ $used_pct -gt 90 ]] && color="$AURA_RED"
        echo -e "${color}${used_pct}%RAM${AURA_RESET}"
    fi
}

function aura_get_latency() {
    # Quick ping check (1 packet, 1s timeout)
    if [[ -n "$SSH_CONNECTION" ]]; then
        local gateway=$(ip route | grep default | awk '{print $3}' | head -n1)
        if [[ -n "$gateway" ]]; then
            local ping_val=$(ping -c 1 -W 1 "$gateway" 2>/dev/null | grep time= | awk -F'time=' '{print $2}' | cut -d' ' -f1)
            [[ -n "$ping_val" ]] && echo -e "${AURA_BLUE}${ping_val%.*}ms${AURA_RESET}"
        fi
    fi
}

function aura_sec_network() {
    local status=""
    # VPN Detection
    if ip addr show 2>/dev/null | grep -qE "tun[0-9]|tap[0-9]|ppp[0-9]"; then
        status+="${AURA_GREEN}${AURA_VPN_SYMBOL}${AURA_RESET}"
    else
        status+="${AURA_GRAY}${AURA_VPN_SYMBOL}${AURA_RESET}"
    fi
    # Proxy Detection
    if [[ -n "$http_proxy" ]] || [[ -n "$https_proxy" ]]; then
        status+=" ${AURA_CYAN}${AURA_PROXY_SYMBOL}${AURA_RESET}"
    fi
    echo -e "$status"
}

function aura_is_recon_mode() {
    # Check if security tools exist in current directory or are common in history
    local tools=("nmap" "amass" "subfinder" "gobuster" "nikto" "sqlmap")
    for tool in "${tools[@]}"; do
        if [[ -f "$tool" ]] || [[ -d ".git" && $(ls | grep -iE "$tool") ]]; then
            return 0
        fi
    done
    return 1
}

function aura_get_jobs() {
    local jobs_count=$(jobs -r | wc -l)
    if [[ $jobs_count -gt 0 ]]; then
        echo -e "${AURA_CYAN} ${jobs_count}${AURA_RESET}"
    fi
}

function aura_get_cloud_context() {
    local cloud=""
    # AWS Profile
    if [[ -n "$AWS_PROFILE" ]]; then
        local color="$AURA_CYAN"
        [[ "$AWS_PROFILE" == *"prod"* ]] && color="$AURA_RED"
        cloud+="${color}aws:${AWS_PROFILE}${AURA_RESET}"
    fi
    # GCP Project
    if [[ -n "$CLOUDSDK_CORE_PROJECT" ]]; then
        local color="$AURA_BLUE"
        [[ "$CLOUDSDK_CORE_PROJECT" == *"prod"* ]] && color="$AURA_RED"
        [[ -n "$cloud" ]] && cloud+=" "
        cloud+="${color}gcp:${CLOUDSDK_CORE_PROJECT}${AURA_RESET}"
    fi
    echo -e "$cloud"
}

function aura_is_git_conflict() {
    if [[ -d ".git" ]] && command -v git >/dev/null 2>&1; then
        if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
            if [[ -n $(git ls-files -u) ]]; then
                echo -e "${AURA_RED}󰲗 CONFLICT${AURA_RESET}"
            fi
        fi
    fi
}

function aura_get_venv() {
    if [[ -n "$VIRTUAL_ENV" ]]; then
        echo -e "${AURA_BLUE}(venv) ${AURA_RESET}"
    fi
}

function aura_get_session_duration() {
    local now=$(date +%s)
    local diff=$((now - AURA_START_TIME))
    local min=$((diff / 60))
    local sec=$((diff % 60))
    echo "${min}m ${sec}s"
}

function aura_strip_ansi() {
    echo -e "$1" | sed 's/\x1b\[[0-9;]*m//g'
}




