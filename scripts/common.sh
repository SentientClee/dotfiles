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
