# 🌌 Aura-Shell 
### *The Modern Bash Enhancement Framework*

Aura-Shell (Aura-SH) is a high-performance, aesthetically-driven Bash enhancement framework. It provides the richness of Oh-My-Zsh while maintaining the raw speed and compatibility of pure Bash.

> **"Made for developers who vibe code."**

---

## 🔥 Why Aura-Shell?

*   🚀 **Performance First**: Zero-lag prompt rendering using async background workers for Git and system tasks.
*   🌌 **Cyberpunk Aesthetics**: Beautiful Neon Cyber and Red Team themes out of the box.
*   🛡️ **Security Conscious**: Built-in "Red Team" mode for stealth and security-focused workflows.
*   📦 **Modular by Design**: Drop any `.sh` script into the `plugins/` directory, and it's live.
*   📊 **Intelligent Dashboard**: Start your session with a clean summary of your system and activity.
*   󰚩 **AI Suggester**: Context-aware command suggestions to speed up your workflow.

---

## ✨ Features Breakdown

| Feature | Description |
| :--- | :--- |
| **Powerline+ UI** | 5+ design modes including `classic`, `cyber`, `rounded`, `hacker`. |
| **Async Git** | Never wait for `git status` again. Smart dirty/ahead indicators. |
| **Security Radar** | 🛡️ Detects risky commands (`rm -rf /`) and offers protection. |
| **DevOps Context**| Auto-detects Node, Python, Go, Rust, Docker, and K8s. |
| **Perf Engine** | ⏱️ Tracks command execution time and highlights slow tasks. |
| **Session Stats** | `stats` command to see today's activity and most used tools. |
| **Adaptive Layout**| Automatically switches to `compact` mode on small terminal windows. |
| **Truecolor RGB** | 🌈 High-fidelity 24-bit color gradients. |
| **Smart Aliases** | `aura alias` to save your productivity shortcuts permanently. |

---

## 🛠 Installation

### 1-Command Setup
Open your terminal and run:
```bash
git clone https://github.com/your-repo/aura-shell.git && cd aura-shell && bash install.sh
```

*(If you have the files locally, just run `bash install.sh` from the project directory.)*

### Update Configuration
To apply changes immediately:
```bash
source ~/.bashrc
```

---

## 🎮 Essential Commands

- `aura help` - Show the master command list.
- `aura-db` - Launch the interactive Aura Dashboard.
- `sysmon` - Open the built-in system monitor.
- `red-mode` - Switch to Red Team / Security theme.
- `neon-mode` - Switch back to the default Neon Cyber theme.

---

## 🧩 Plugin System
Want to add more? Just add a script to `~/.aura-shell/plugins/`:
```bash
# Example: ~/.aura-shell/plugins/hello.sh
function aura_hello() {
    echo "Hello from Aura!"
}
```

---

## 🌌 Aesthetics Tip
*Recommended Font: [JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads)*

---
**🌌 Aura-Shell v0.2.0** | Built for the NEXT generation of terminal users.
