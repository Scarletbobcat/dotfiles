# Loads every file in tools/, one per tool.
#
# To add a tool, create tools/<name>.zsh and start it with:
#   command -v <name> &>/dev/null || return
# To remove a tool, delete its file. Tool files must not depend on each other;
# if the order matters, the code belongs in a numbered file instead.
#
# This runs before 40-aliases so aliases can't change how tool code is parsed.

for _zsh_tool in ~/.config/zsh/tools/*.zsh(N); do
    source "$_zsh_tool"
done
unset _zsh_tool
