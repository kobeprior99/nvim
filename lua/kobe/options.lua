require "nvchad.options"

-- add yours here!

---------------------------------------------------------------------
-- Editor Options
---------------------------------------------------------------------

-- Faster leader-key mappings
vim.opt.timeoutlen = 300

-- Line numbers
vim.opt.relativenumber = true

-- Disable line wrapping
vim.opt.wrap = false

-- Keep context visible above and below the cursor
vim.opt.scrolloff = 8

---------------------------------------------------------------------
-- Code Folding (Tree-sitter)
---------------------------------------------------------------------

-- Use Tree-sitter for syntax-aware folding
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"

-- Start with all folds expanded
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
