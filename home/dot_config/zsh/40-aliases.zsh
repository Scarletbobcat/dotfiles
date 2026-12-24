# Aliases and small functions. Anything a tool needs to work goes in tools/.

# ---------------------------------------------------------------------------
# Shell
# ---------------------------------------------------------------------------

# Reload shell to pick up config changes
alias reload!='exec zsh'

# Clipboard
alias copy='pbcopy'
alias paste='pbpaste'

# ---------------------------------------------------------------------------
# Files and directories (eza — modern ls)
# ---------------------------------------------------------------------------

alias ls='eza -lh --group-directories-first --icons=auto'
alias lsa='ls -a'
alias la='eza -lah --group-directories-first --icons=auto'
alias lt='eza --tree --level=2 --long --icons --git'
alias lta='lt -a'

# Quick parent-directory hops
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# ---------------------------------------------------------------------------
# Git (beyond the aliases in ~/.config/git/config)
# ---------------------------------------------------------------------------

alias g='git'
alias gcm='git commit -m'
alias gcam='git commit -a -m'
alias gcad='git commit -a --amend'

# ---------------------------------------------------------------------------
# Other tools
# ---------------------------------------------------------------------------

alias d='docker'
alias t='tmux attach || tmux new -s Work'

# Clear screen + Claude Code
alias cx='printf "\033[2J\033[3J\033[H" && claude'

# Prevent zsh autocorrect from mangling 1Password CLI commands
alias op="nocorrect op"

# br's installer sometimes leaves an alias that conflicts with the br command
unalias br 2>/dev/null

# nvim — open current dir if no args, else open the args
n() {
    if [ "$#" -eq 0 ]; then
        command nvim .
    else
        command nvim "$@"
    fi
}
