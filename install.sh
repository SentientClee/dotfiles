#!/bin/bash
set -euo pipefail
scripts_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/scripts"

source "$scripts_dir/common.sh"

likely_os=$(detect_likely_os)
if [[ $likely_os = "unknown" ]]; then
  echo "${red}unsupported OS, update the script dummy"
  exit 1
fi

# export the likely_os and scripts_dir so scripts can use it.
export likely_os

# Each command line argument a pkg name stow should expect
for i in "$@"; do
  echo "installing $i pkg"

  scripts_dir="$(cd "$(dirname "$0")" && pwd)/scripts"

  # Run the install script for that pkg from scripts/ folder
  bash "$scripts_dir/$i.sh"

  # Stow the dotfiles in the $HOME directory (usually into .config)
  stow --dir "$HOME/dotfiles" --target "$HOME" $i
done
