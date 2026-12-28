return {
  {
    "stevearc/conform.nvim",
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "kobe.configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "kobe.configs.lspconfig"
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    opts = nil, -- NvChad's default opts call the removed `configs.setup`
    config = function()
      local ts = require "nvim-treesitter"
      ts.setup {}

      ts.install {
        "vim", "vimdoc", "lua", "luadoc", "query",
        "python", "cpp", "c", "rust", "astro", "typescript",
        "bash", "markdown", "markdown_inline",
        "html", "css", "json", "yaml",
      }

      -- `main` no longer auto-enables highlighting/indent; do it per filetype
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          local lang = vim.treesitter.language.get_lang(args.match)
          if lang and pcall(vim.treesitter.start, args.buf) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },

  -- Render markdown inside the buffer (:RenderMarkdown toggle)
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = "markdown",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {},
  },
}
