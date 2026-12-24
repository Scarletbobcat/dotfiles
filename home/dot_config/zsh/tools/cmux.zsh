# cmux — terminal app with built-in browser panes
[[ -n $CMUX_CLAUDE_WRAPPER_SHIM ]] || return

# Inside tmux, PATH finds the plain `claude` before cmux's wrapper, which
# loses cmux notifications. Use the wrapper while it exists. It is checked on
# every call because its path belongs to one cmux terminal and can go away
# while tmux keeps running.
claude() {
    if [[ -n $TMUX && -x $CMUX_CLAUDE_WRAPPER_SHIM ]]; then
        "$CMUX_CLAUDE_WRAPPER_SHIM" "$@"
    else
        command claude "$@"
    fi
}
