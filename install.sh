#!/usr/bin/env bash
# Symlink every package in this repo into $HOME with GNU stow.
# Usage: ./install.sh            -> stow all packages
#        ./install.sh nvim zsh   -> stow only those
set -euo pipefail
cd "$(dirname "$0")"

command -v stow >/dev/null || { echo "stow not found: sudo pacman -S stow"; exit 1; }

if [ $# -gt 0 ]; then
    pkgs=("$@")
else
    pkgs=()
    for d in */; do pkgs+=("${d%/}"); done
fi

for p in "${pkgs[@]}"; do
    echo "-> $p"
    stow -v -R -t "$HOME" "$p"
done
