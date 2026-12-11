#!/bin/bash
set -euo pipefail
scripts_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$scripts_dir/common.sh"

likely_os="${likely_os:-$(detect_likely_os)}"

# *** MacOS installation ***
# 
# Rely on Homebrew via `brew install`.
if [[ $likely_os == "macos" ]]; then
  brew_ensure neovim ripgrep fd fzf
  require_cmds node go
fi

# *** Arch/CachyOS installation ***
#
# Rely on Pacman via `sudo pacman -S`.
if [[ $likely_os == "arch" ]]; then
  pacman_ensure neovim ripgrep fd fzf nodejs npm go
fi
