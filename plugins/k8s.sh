# Kubernetes Context Awareness for Aura-Shell (Strategic Version)

function aura_k8s_info() {
    if ! command -v kubectl >/dev/null 2>&1; then
        return
    fi

    local context=""
    # Faster check via config if possible
    if [[ -f "$HOME/.kube/config" ]]; then
        context=$(grep "current-context:" "$HOME/.kube/config" | awk '{print $2}')
    else
        context=$(kubectl config current-context 2>/dev/null)
    fi

    if [[ -n "$context" ]]; then
        local color="$AURA_K8S_BLUE"
        local warn=""
        # ⚠️ Strategic Warning for Production Contexts
        if [[ "$context" == *"prod"* ]] || [[ "$context" == *"production"* ]]; then
            color="$AURA_RED"
            warn=" ⚠️"
        fi
        echo -e "${color}${AURA_K8S_SYMBOL} ${context}${warn}${AURA_RESET}"
    fi
}

