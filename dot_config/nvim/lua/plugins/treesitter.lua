-- Syntax highlighting for languages in ~/code that the LazyVim extras don't cover.
return {
  "nvim-treesitter/nvim-treesitter",
  opts = {
    ensure_installed = { "css", "scss", "sql", "htmldjango", "prisma", "just", "liquid", "rust", "swift", "php" },
  },
}
