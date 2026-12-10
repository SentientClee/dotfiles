#!/bin/bash
set -euo pipefail
scripts_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$scripts_dir/common.sh"

likely_os="${likely_os:-$(detect_likely_os)}"

# Should install needed dependencies for neovim.
# neovim - duh!
# ripgrep
# fd
# fzf
# NodeJs (via fnm)
# golang

# * MacOS installation *
# 
# Rely on Homebrew via `brew install`.
mac_brew_deps=(neovim ripgrep fd fzf)
mac_manual_deps=(node go)

if [[ $likely_os == "macos" ]]; then
  # Install brew deps if not already installed (idempotent)
  echo "installing Homebrew dependencies on your Mac"
  for dep in ${mac_brew_deps[@]}; do
    if brew info $dep >/dev/null; then
      ok $dep
    else
      brew install $dep
      ok $dep
    fi
  done

  # Check that manual deps are installed
  echo "checking manual install dependencies on your Mac"
  missing=0
  for dep in ${mac_manual_deps[@]}; do
    if check $dep; then
      ok $dep
    else
      fail $dep
      missing=$((missing + 1))
    fi
  done

  if [[ $missing -gt 0 ]]; then
    echo $'\n'"${red}missing $missing required dependency/dependencies, install them before continuing"
    exit 1
  fi
fi

# * Arch/CachyOS installation *
#
# Rely on Pacman via `sudo pacman -S`.
