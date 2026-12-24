# Prompt. Loads last because starship overrides PS1.

command -v starship &>/dev/null && eval "$(starship init zsh)"
