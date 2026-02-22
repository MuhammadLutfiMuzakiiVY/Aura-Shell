# 🌌 Aura-Shell for PowerShell (Universal Core)
# Version: v0.9.0-PS Quantum Intelligence

# --- 🌈 Truecolor Color Engine ---
$ESC = [char]27
$AURA_RESET = "$ESC[0m"
$AURA_BOLD = "$ESC[1m"
$AURA_GRAY = "$ESC[38;5;244m"
$AURA_RED = "$ESC[38;2;255;85;85m"
$AURA_GREEN = "$ESC[38;2;80;250;123m"
$AURA_YELLOW = "$ESC[38;2;241;250;140m"
$AURA_BLUE = "$ESC[38;2;139;233;253m"
$AURA_PURPLE = "$ESC[38;2;189;147;249m"
$AURA_CYAN = "$ESC[38;2;139;233;253m"
$AURA_TRUE_PURPLE = "$ESC[38;2;141;93;255m"
$AURA_TRUE_CYAN = "$ESC[38;2;0;255;255m"

# --- 🧠 Utils ---
function Get-AuraCwd {
    $path = $ExecutionContext.SessionState.Path.CurrentLocation.Path
    $home = $HOME
    if ($path.StartsWith($home)) {
        $path = "~" + $path.Substring($home.Length)
    }
    return $path
}

function Get-AuraGitInfo {
    if (!(Test-Path .git)) { return "" }
    try {
        $branch = git symbolic-ref --short HEAD 2>$null
        if (!$branch) { $branch = git rev-parse --short HEAD 2>$null }
        $status = git status --porcelain 2>$null
        $dirty = if ($status) { " $AURA_RED✗$($status.Count)$AURA_RESET" } else { " $AURA_GREEN✓$AURA_RESET" }
        return "$AURA_GREEN($branch$dirty)$AURA_RESET"
    }
    catch { return "" }
}

function Get-AuraRuntime {
    $runtime = ""
    if (Test-Path "package.json") { $runtime += "[node]" }
    if (Test-Path "requirements.txt") { $runtime += "[py]" }
    if (Test-Path "go.mod") { $runtime += "[go]" }
    if (Test-Path "Cargo.toml") { $runtime += "[rust]" }
    return if ($runtime) { "$AURA_YELLOW$runtime$AURA_RESET " } else { "" }
}

# --- 🛡️ Security Engine ---
function Check-AuraRisk($CommandLine) {
    if ($CommandLine -match "rm -rf \*" -or $CommandLine -match "Remove-Item -Recurse -Force \*") {
        Write-Host "`n$ESC[48;2;255;0;0m$ESC[38;2;255;255;255m 🛡️ AURA CORE PROTECTION 🛡️ $AURA_RESET" -ForegroundColor Red
        Write-Host "DESTRUCTIVE COMMAND DETECTED: $CommandLine" -ForegroundColor Red
        $confirm = Read-Host "Type 'CONFIRM-ACTION' to proceed"
        if ($confirm -ne "CONFIRM-ACTION") {
            Write-Host "Safeguard Enforced. Operation aborted." -ForegroundColor Green
            throw "Aura blocked destructive execution."
        }
    }
}

# --- 🎨 Prompt Engine ---
function prompt {
    $lastExitCode = $LASTEXITCODE
    $statusIcon = ""
    $accent = $AURA_TRUE_CYAN
    
    if ($lastExitCode -ne 0 -and $lastExitCode -ne $null) {
        $statusIcon = "$AURA_RED✘ $AURA_RESET"
        $accent = $AURA_RED
    }

    $cwd = Get-AuraCwd
    $git = Get-AuraGitInfo
    $runtime = Get-AuraRuntime
    $time = Get-Date -Format "HH:mm:ss"
    
    # Right Side Simulation
    $line1Left = "$AURA_TRUE_PURPLE╭─$AURA_RESET $($env:USERNAME)@$($env:COMPUTERNAME) $AURA_GRAY󰇙$AURA_RESET $AURA_BLUE$cwd$AURA_RESET $git $runtime"
    
    # Calculate padding for time on right
    $hostWidth = $Host.UI.RawUI.WindowSize.Width
    $cleanLine1 = $line1Left -replace "\e\[[0-9;]*m", ""
    $pad = $hostWidth - $cleanLine1.Length - $time.Length - 1
    $padding = if ($pad -gt 0) { " " * $pad } else { " " }

    Write-Host "" # New line
    Write-Host $line1Left -NoNewline
    Write-Host $padding -NoNewline
    Write-Host $time -ForegroundColor Gray
    
    Write-Host "$AURA_TRUE_PURPLE╰─$AURA_RESET $accent⚡ aura ❯$AURA_RESET $statusIcon" -NoNewline
    
    return " "
}

# Welcome Dashboard
Clear-Host
Write-Host "🌌 Aura-Shell v0.9.0-PS [Quantum Intelligence]" -ForegroundColor Cyan
Write-Host "PowerShell Core Integrated successfully." -ForegroundColor Green
