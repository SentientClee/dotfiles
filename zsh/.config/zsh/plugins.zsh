eval "$(fzf --zsh)"

# source zsh plugins
for name in zsh-autosuggestions zsh-syntax-highlighting; do
  for p in \
      "${HOMEBREW_PREFIX:-/opt/homebrew}/share/$name/$name.zsh" \
      "/usr/share/zsh/plugins/$name/$name.zsh"; do
    [[ -r "$p" ]] && source "$p" && break
  done
done
