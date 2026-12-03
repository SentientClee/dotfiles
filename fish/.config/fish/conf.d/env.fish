# colorful man pages
if command -q bat
    set -gx MANROFFOPT "-c"
    set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"
end

# configure editor
if command -q nvim
  set -gx EDITOR nvim
  set -gx SUDO_EDITOR nvim
end
