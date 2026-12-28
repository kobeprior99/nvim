require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "ruff" }
-- Ruff settings (optional, but E501 "line too long" is off by default)
vim.lsp.config("ruff", {
  init_options = {
    settings = {
      lineLength = 88,
      lint = { select = { "E", "F", "W", "I" } }, -- E501 line length, F841 unused var, F401 unused import, I import sorting
    },
  },
})
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
