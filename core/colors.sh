#!/bin/bash

# 🌈 Aura-Shell: Truecolor Gradient Engine
# Using RGB escape codes: \e[38;2;R;G;Bm

function aura_hex_to_rgb() {
    local hex=$1
    local r=$(printf "%d" "0x${hex:0:2}")
    local g=$(printf "%d" "0x${hex:2:2}")
    local b=$(printf "%d" "0x${hex:4:2}")
    echo "$r;$g;$b"
}

# Gradient Constants (Neon Cyber)
export AURA_TRUE_PURPLE='\[\e[38;2;141;93;255m\]'
export AURA_TRUE_CYAN='\[\e[38;2;0;255;255m\]'
export AURA_TRUE_MAGENTA='\[\e[38;2;255;0;255m\]'
export AURA_TRUE_GOLD='\[\e[38;2;255;215;0m\]'

# Animation Framerate Helper
AURA_FRAME=0
function aura_get_anim() {
    local frames=("⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏")
    echo -n "${frames[$AURA_FRAME]}"
    AURA_FRAME=$(( (AURA_FRAME + 1) % 10 ))
}
