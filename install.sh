#!/bin/bash

# 🌌 Aura-Shell v0.3.0: Professional Installer

AURA_INSTALL_DIR="$HOME/.aura-shell"
BASHRC="$HOME/.bashrc"
REPO_PATH=$(pwd)

echo -e "\e[38;5;198m"
echo "   🌌 A U R A - S H E L L"
echo "      Next-Gen Bash Framework"
echo "   ---------------------------"
echo -e "\e[0m"

# 1. Backup .bashrc
echo -e "\e[38;5;244m[1/4] Backing up .bashrc...\e[0m"
cp "$BASHRC" "${BASHRC}.aura_backup"

# 2. Setup Directory
echo -e "\e[38;5;244m[2/4] Setting up files...\e[0m"
mkdir -p "$AURA_INSTALL_DIR"
cp -r ./* "$AURA_INSTALL_DIR/"

# 3. Inject Config
echo -e "\e[38;5;244m[3/4] Injecting configuration...\e[0m"
if ! grep -q "AURA_DIR" "$BASHRC"; then
    cat << 'EOF' >> "$BASHRC"

# 🌌 Aura-Shell Configuration
export AURA_THEME="cyber"              # cyber, minimal, hacker
export AURA_PROMPT_STYLE="classic"     # classic, rounded, compact
export AURA_MOOD="pro"                 # pro (rich), focus (minimal)
export AURA_COMPRESS_PATH="extreme"    # extreme (a/b/c), normal
export AURA_PATH_DEPTH=3               # how many folders to show
export AURA_PLUGINS=(git node security k8s help)
source ~/.aura-shell/aura.sh
EOF
fi

# 4. Finalize
echo -e "\e[38;5;82m[4/4] Installation complete!\e[0m"
echo ""
# 4. PowerShell Integration (Bonus)
echo -e "\e[38;5;244m[4/4] Checking for PowerShell...\e[0m"
if command -v pwsh >/dev/null || command -v powershell >/dev/null; then
    PS_PROFILE_DIR="$HOME/Documents/PowerShell"
    [ ! -d "$PS_PROFILE_DIR" ] && mkdir -p "$PS_PROFILE_DIR"
    PS_PROFILE="$PS_PROFILE_DIR/Microsoft.PowerShell_profile.ps1"
    
    cp "$AURA_INSTALL_DIR/aura.ps1" "$PS_PROFILE_DIR/aura.ps1"
    
    if ! grep -q "aura.ps1" "$PS_PROFILE" 2>/dev/null; then
        echo "source $PS_PROFILE_DIR/aura.ps1" >> "$PS_PROFILE"
        echo -e "\e[32m[✓] PowerShell Profile updated!\e[0m"
    fi
fi

echo -e "\n\e[32m✨ Aura-Shell v0.9.0 installed successfully!\e[0m"
echo -e "Restart your terminal or run: \e[36msource ~/.bashrc\e[0m"
echo ""
echo -e "\e[38;5;198mVibe code. Stay neon.\e[0m"
