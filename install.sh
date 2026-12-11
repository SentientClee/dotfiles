#!/bin/bash
set -euo pipefail
scripts_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/scripts"

source "$scripts_dir/common.sh"

check stow || { echo "${red}stow not found, install it with brew or pacman${nc}"; exit 1; }

likely_os=$(detect_likely_os)
if [[ $likely_os = "unknown" ]]; then
  echo "${red}unsupported OS, make sure a package manager is installed and/or update the script dummy."
  exit 1
fi

export likely_os

# Each command line argument a pkg name stow should expect
for i in "$@"; do
  echo "installing $i pkg"

  # Run the install script for that pkg from scripts/ folder
  bash "$scripts_dir/$i.sh"

  echo "stowing $i config"

  # Stow the dotfiles in the $HOME directory (usually into .config)
  stow --dir "$(dirname "$scripts_dir")" --target "$HOME" $i

  echo "$i install complete"$'\n'
done
