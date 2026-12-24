# zoxide — smart cd (`z <pattern>` jumps to frecent matches; `zi` for picker)
command -v zoxide &>/dev/null || return

eval "$(zoxide init zsh)"

# Bare `cd` and `cd <real-dir>` work as before; `cd <fuzzy>` uses zoxide.
alias cd="zd"
zd() {
    if (( $# == 0 )); then
        builtin cd ~ || return
    elif [[ -d $1 ]]; then
        builtin cd "$1" || return
    else
        if ! z "$@"; then
            echo "Error: Directory not found"
            return 1
        fi
        printf "\U000F17A9 "
        pwd
    fi
}
