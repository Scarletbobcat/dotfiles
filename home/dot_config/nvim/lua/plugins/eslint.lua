-- Make ESLint work in any project, based only on what the project has installed.
-- Most use the language server, which the LazyVim eslint extra sets up. Two
-- cases need special handling:
--
-- 1. ESLint isn't installed in the project (no node_modules yet). Don't start
--    the server, or every JS/TS file pops up "Unable to find ESLint library".
-- 2. ESLint 9 with an old .eslintrc file (Next.js projects using `next lint`).
--    Mason's server can't read .eslintrc with ESLint 9, so run the project's
--    own ESLint through nvim-lint instead.

local flat = vim.tbl_map(function(ext)
  return "eslint.config." .. ext
end, { "js", "mjs", "cjs", "ts", "mts", "cts" })
local legacy = { ".eslintrc", ".eslintrc.js", ".eslintrc.cjs", ".eslintrc.json", ".eslintrc.yaml", ".eslintrc.yml" }

-- Closest parent directory with ESLint installed, for a buffer or path.
local function eslint_root(source)
  -- fs.root returns the folder holding the match, which here is node_modules.
  local node_modules = vim.fs.root(source, "node_modules/eslint")
  return node_modules and vim.fs.dirname(node_modules)
end

-- Look upward from the file, not just at the root: in a monorepo ESLint is often
-- installed at the top while each package has its own config.
local function needs_legacy_mode(source, root)
  if vim.fs.root(source, flat) or not vim.fs.root(source, legacy) then
    return false
  end
  local ok, lines = pcall(vim.fn.readfile, vim.fs.joinpath(root, "node_modules/eslint/package.json"))
  return ok and table.concat(lines, "\n"):match('"version"%s*:%s*"9%.') ~= nil
end

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        eslint = {
          root_dir = function(bufnr, on_dir)
            local root = eslint_root(bufnr)
            if root and not needs_legacy_mode(bufnr, root) then
              dofile(vim.api.nvim_get_runtime_file("lsp/eslint.lua", false)[1]).root_dir(bufnr, on_dir)
            end
          end,
        },
      },
    },
  },
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      local base = require("lint.linters.eslint")
      opts.linters.eslint_legacy = vim.tbl_extend("force", base, {
        condition = function(ctx)
          local root = eslint_root(ctx.filename)
          return root ~= nil and needs_legacy_mode(ctx.filename, root)
        end,
        cmd = function()
          return vim.fs.joinpath(eslint_root(0), "node_modules/.bin/eslint")
        end,
        args = {
          "--format",
          "json",
          "--stdin",
          "--stdin-filename",
          function()
            return vim.api.nvim_buf_get_name(0)
          end,
          "--resolve-plugins-relative-to",
          function()
            return eslint_root(0)
          end,
        },
        env = vim.tbl_extend("force", vim.fn.environ(), { ESLINT_USE_FLAT_CONFIG = "false" }),
        parser = function(...)
          return vim.tbl_filter(function(d)
            return not d.message:find("^File ignored")
          end, base.parser(...))
        end,
      })
      for _, ft in ipairs({ "javascript", "javascriptreact", "typescript", "typescriptreact" }) do
        opts.linters_by_ft[ft] = opts.linters_by_ft[ft] or {}
        table.insert(opts.linters_by_ft[ft], "eslint_legacy")
      end
    end,
  },
}
