#!/bin/bash
set -euo pipefail
scripts_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
zsh_pkg_dir="$scripts_dir/../zsh/.config/zsh"
source "$scripts_dir/common.sh"

likely_os="${likely_os:-$(detect_likely_os)}"

# *** MacOS installation ***
# 
# Rely on Homebrew via `brew install`.
if [[ $likely_os == "macos" ]]; then
  brew_ensure bat eza fzf gitstatus zoxide zsh-autosuggestions zsh-syntax-highlighting
  require_cmds zsh
fi

# *** Arch/CachyOS installation ***
#
# Rely on Pacman via `sudo pacman -S`.
if [[ $likely_os == "arch" ]]; then
  pacman_ensure zsh bat eza fzf zoxide zsh-autosuggestions zsh-syntax-highlighting

  # gitstatus is only in the AUR, so clone it instead.
  gitstatus_dir="${XDG_DATA_HOME:-$HOME/.local/share}/gitstatus"
  if [[ ! -d "$gitstatus_dir" ]]; then
    git clone --depth=1 https://github.com/romkatv/gitstatus.git "$gitstatus_dir"
  fi
  ok gitstatus
fi

# Set up secrets.zsh and machine.zsh if missing
for f in secrets machine; do
  if [[ ! -f "$zsh_pkg_dir/$f.zsh" ]]; then
    cp "$zsh_pkg_dir/$f.zsh.example" "$zsh_pkg_dir/$f.zsh"
    echo "${yellow}[todo]${nc} fill in $zsh_pkg_dir/$f.zsh"
  fi
done
