-- Point pyright at the project's own virtualenv. By default it uses whichever
-- `python` is on PATH, so Django and other project packages show as missing
-- imports. Uses an activated virtualenv if there is one, otherwise the closest
-- .venv or venv above the file. `:VenvSelect` still overrides this.
local function find_python(root)
  local dirs = { vim.env.VIRTUAL_ENV }
  local file = vim.api.nvim_buf_get_name(0)
  for _, start in ipairs({ file ~= "" and vim.fs.dirname(file) or root, root }) do
    local found = vim.fs.find({ ".venv", "venv" }, { path = start, upward = true, type = "directory", limit = 5 })
    vim.list_extend(dirs, found)
  end
  for _, dir in pairs(dirs) do
    local python = vim.fs.joinpath(dir, "bin/python")
    if vim.fn.executable(python) == 1 then
      return python
    end
  end
end

return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      pyright = {
        before_init = function(_, config)
          local python = config.root_dir and find_python(config.root_dir)
          if python then
            config.settings.python = vim.tbl_extend("force", config.settings.python or {}, { pythonPath = python })
          end
        end,
      },
    },
  },
}
