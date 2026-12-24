# mise — runtime version manager (replaces rbenv, pyenv, nvm, etc.)
command -v mise &>/dev/null || return

eval "$(mise activate zsh)"
