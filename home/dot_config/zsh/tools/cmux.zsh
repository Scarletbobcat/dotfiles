# cmux — terminal app with built-in browser panes
[[ -n $TMUX || -n $CMUX_CLAUDE_WRAPPER_SHIM ]] || return

# Inside tmux, PATH finds the plain `claude` before cmux's wrapper, which
# loses cmux status and notifications. Use the wrapper while it exists.
#
# A shell in tmux can outlive its cmux tab, so first read the values of the tab
# that attached last. tmux.conf (update-environment) keeps them current.
claude() {
    if [[ -n $TMUX ]]; then
        eval "$(tmux show-environment -s 2>/dev/null | grep '^CMUX_[A-Z0-9_]*=')"
    fi
    if [[ -n $TMUX && -x $CMUX_CLAUDE_WRAPPER_SHIM ]]; then
        "$CMUX_CLAUDE_WRAPPER_SHIM" "$@"
    else
        command claude "$@"
    fi
}
