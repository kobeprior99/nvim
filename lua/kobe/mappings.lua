require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

local folded = false
vim.keymap.set("n", "<leader>zf", function()
  if folded then
    vim.cmd("normal! zR")
  else
    vim.cmd("normal! zM")
  end
  folded = not folded
end, { desc = "Toggle fold all" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
