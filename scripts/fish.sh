#!/bin/bash
set -euo pipefail
scripts_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$scripts_dir/common.sh"

likely_os="${likely_os:-$(detect_likely_os)}"

# *** MacOS installation ***
#
# Rely on Homebrew via `brew install`.
if [[ $likely_os == "macos" ]]; then
  brew_ensure fish eza zoxide bat fzf fastfetch starship tealdeer
fi

# *** Arch/CachyOS installation ***
#
# Rely on Pacman via `sudo pacman -S`.
if [[ $likely_os == "arch" ]]; then
  pacman_ensure fish eza zoxide bat fzf fastfetch starship tealdeer pkgfile

  # fish's command-not-found handler uses pkgfile, which needs its database.
  # pkgfile is Arch/CachyOS only.
  if [[ -z "$(ls -A /var/cache/pkgfile 2>/dev/null)" ]]; then
    sudo pkgfile --update
  fi
fi
