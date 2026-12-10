#!/bin/bash

# stow the pkg

# Each command line argument a pkg name stow should expect
for i in "$@"; do
  echo "Installing $i"

  # Run the install script for that pkg from scripts/ folder
  bash "./scripts/$i.sh"

  # Called from install.sh script in ~/dotfiles directory.
  # Target will be ~ (the parent directory) if that is where your dotfiles live.
  stow $i
done
