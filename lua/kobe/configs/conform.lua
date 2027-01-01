local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    python = { "ruff_organize_imports", "ruff_format" },
    -- css = { "prettier" },
    -- html = { "prettier" },
  },

  -- Only the formatters listed above run on save. "never" stops clangd/texlab
  -- from restyling C++ and LaTeX files; use <leader>fm to format those by hand.
  format_on_save = {
    timeout_ms = 1000,
    lsp_format = "never",
  },
}

return options
