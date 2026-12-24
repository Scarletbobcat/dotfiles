# History, key bindings, and default editor.

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE EXTENDED_HISTORY

# Force emacs keys. zsh picks vi mode when it starts with EDITOR/VISUAL
# containing "vi", which tmux panes inherit, and Option+Backspace then
# drops into vi command mode instead of deleting a word.
bindkey -e

export EDITOR='nvim'
export VISUAL='nvim'
