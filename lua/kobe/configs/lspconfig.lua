require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "ruff", "basedpyright", "clangd", "texlab" }
-- Ruff settings (optional, but E501 "line too long" is off by default)
vim.lsp.config("ruff", {
  init_options = {
    settings = {
      lineLength = 88,
      lint = { select = { "E", "F", "W", "I" } }, -- E501 line length, F841 unused var, F401 unused import, I import sorting
    },
  },
})

-- Types, hover, rename and go-to-definition; Ruff handles linting and imports
vim.lsp.config("basedpyright", {
  settings = {
    basedpyright = {
      disableOrganizeImports = true,
      analysis = { typeCheckingMode = "standard" },
    },
  },
})

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
