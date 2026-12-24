# Completion system and shell plugins. The order in this file matters.

# 1. Completion directories must be on fpath before compinit runs.
#    Docker Desktop may add its own block to ~/.zshrc again after an update;
#    this line already covers it, so that block can be deleted.
fpath=($HOME/.docker/completions /opt/homebrew/share/zsh-completions $fpath)
autoload -Uz compinit && compinit

# Case-insensitive completion for lowercase
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# 2. fzf-tab loads after compinit, but before plugins that wrap widgets.
[[ -f /opt/homebrew/share/fzf-tab/fzf-tab.zsh ]] && source /opt/homebrew/share/fzf-tab/fzf-tab.zsh

# 3. Plugins that wrap widgets.
[[ -f /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
[[ -f /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
