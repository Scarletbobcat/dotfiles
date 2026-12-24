# fzf — fuzzy finder
command -v fzf &>/dev/null || return

# Shell integration (Ctrl-R history search, Ctrl-T file picker, **<Tab>)
source <(fzf --zsh)

# File picker with a bat preview; `eff` opens the pick in $EDITOR
alias ff="fzf --preview 'bat --style=numbers --color=always {}'"
alias eff='$EDITOR "$(ff)"'

# scp a fuzzy-picked file to a destination, e.g. `sff host:/tmp/`
sff() {
    if [ $# -eq 0 ]; then
        echo "Usage: sff <destination> (e.g. sff host:/tmp/)"
        return 1
    fi
    local file
    file=$(ff) && [ -n "$file" ] && scp "$file" "$1"
}
