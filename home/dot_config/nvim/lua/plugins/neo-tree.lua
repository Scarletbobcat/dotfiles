return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    filesystem = {
      filtered_items = {
        visible = true, -- Displays hidden files with a dimmed/faded look
        hide_dotfiles = false, -- Shows files starting with a dot (.)
        hide_gitignored = false, -- Optional: Shows files listed in .gitignore
      },
    },
  },
}
