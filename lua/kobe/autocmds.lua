require "nvchad.autocmds"

-- Briefly highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("KobeYankHighlight", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})
