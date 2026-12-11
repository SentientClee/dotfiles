# No shebang, this file contains only helpers and should be sourced.

# Colors
red=$'\033[0;31m'
green=$'\033[0;32m'
yellow=$'\033[1;33m'
nc=$'\033[0m'

# Helpers
check() { command -v "$1" &>/dev/null; }
ok() { echo "${green}[ok]${nc} $1"; }
fail() { echo "${red}[missing]${nc} $1"; }
brew_check() { brew list --formula "$1" &>/dev/null; }

# Determine the likely OS based on available package managers.
detect_likely_os() {
  if check brew; then
    echo macos
  elif check pacman; then
    echo arch
  else
    echo unknown
  fi
}

# Install each Homebrew formula that isn't already installed.
brew_ensure() {
  local dep
  for dep in "$@"; do
    brew_check "$dep" || brew install "$dep"
    ok "$dep"
  done
}

# Install each pacman package that isn't already installed.
pacman_ensure() {
  local dep
  local missing=()
  for dep in "$@"; do
    pacman -Q "$dep" &>/dev/null || missing+=("$dep")
  done
  if [[ ${#missing[@]} -gt 0 ]]; then
    sudo pacman -S "${missing[@]}"
  fi
  for dep in "$@"; do
    ok "$dep"
  done
}

# Report each command as ok or missing; return non-zero if any are missing.
require_cmds() {
  local dep missing=0
  for dep in "$@"; do
    if check "$dep"; then
      ok "$dep"
    else
      fail "$dep"
      missing=$((missing + 1))
    fi
  done
  if [[ $missing -gt 0 ]]; then
    echo $'\n'"${red}missing $missing required dependency/dependencies, install them before continuing${nc}"
    return 1
  fi
}
