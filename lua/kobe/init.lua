-- lua/kobe/init.lua
--
-- Entry point for Kobe's personal Neovim configuration.
-- NvChad itself is bootstrapped from init.lua; everything Kobe-specific
-- (options, autocmds, mappings, extra plugins, plugin configs) lives
-- in this namespace, required as a single `require("kobe")` call.

-- Additional editor options on top of NvChad's defaults
require("kobe.options")

-- User autocommands
require("kobe.autocmds")

-- Load keymaps after startup to improve startup time
vim.schedule(function()
  require("kobe.mappings")
end)
