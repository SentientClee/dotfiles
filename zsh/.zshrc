# Sources every *.zsh file in ~/.config/zsh in alphabetical order. Prefix a
# file with `00-` to force it to load first.
for f in ~/.config/zsh/*.zsh; do
  [[ -r "$f" ]] && source "$f"
done
