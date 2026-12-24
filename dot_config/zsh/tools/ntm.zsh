# NTM — Named Tmux Manager (and its safety wrappers)
command -v ntm &>/dev/null || return

eval "$(ntm shell zsh)"
export PATH="$HOME/.ntm/bin:$PATH"
