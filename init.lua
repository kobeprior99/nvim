---------------------------------------------------------------------
-- Global Configuration
---------------------------------------------------------------------

-- Location of the compiled Base46 theme cache (used by NvChad)
vim.g.base46_cache = vim.fn.stdpath("data") .. "/base46/"

-- Leader key (must be set before lazy.setup() so plugin keymaps pick it up)
vim.g.mapleader = " "

---------------------------------------------------------------------
-- Bootstrap lazy.nvim
---------------------------------------------------------------------

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- Install lazy.nvim automatically if it doesn't exist
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end

-- Add lazy.nvim to the runtime path
vim.opt.rtp:prepend(lazypath)

---------------------------------------------------------------------
-- Plugin Manager
---------------------------------------------------------------------

local lazy_config = require("kobe.configs.lazy")

require("lazy").setup({
  {
    "NvChad/NvChad",
    branch = "v2.5",
    lazy = false,
    import = "nvchad.plugins",
  },

  -- Load all of Kobe's plugins from lua/kobe/plugins/
  { import = "kobe.plugins" },
}, lazy_config)

---------------------------------------------------------------------
-- Theme
---------------------------------------------------------------------

-- Load the compiled Base46 colorscheme and statusline
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

---------------------------------------------------------------------
-- Kobe's Configuration
---------------------------------------------------------------------

-- Everything that isn't NvChad/lazy bootstrapping lives under lua/kobe/
require("kobe")
