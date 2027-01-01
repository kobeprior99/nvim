require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- foldlevel is window-local, so each window toggles independently
map("n", "<leader>zf", function()
  vim.cmd("normal! " .. (vim.wo.foldlevel > 0 and "zM" or "zR"))
end, { desc = "Toggle fold all" })

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
