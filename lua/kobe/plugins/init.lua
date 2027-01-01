return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- format on save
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

      local parsers = ts.install {
        "vim", "vimdoc", "lua", "luadoc", "query",
        "python", "cpp", "c", "rust", "astro", "typescript",
        "bash", "markdown", "markdown_inline",
        "html", "css", "json", "yaml",
      }
      -- Headless means the install script is running: finish before it quits
      if #vim.api.nvim_list_uis() == 0 then
        parsers:wait(300000)
      end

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

  -- LaTeX: \ll compile, \lv view PDF, \le errors
  {
    "lervag/vimtex",
    lazy = false, -- VimTeX lazy-loads itself
    init = function()
      -- Skim supports PDF <-> source sync; otherwise use the default viewer
      if vim.fn.isdirectory "/Applications/Skim.app" == 1 then
        vim.g.vimtex_view_method = "skim"
      end
    end,
  },

  -- Jump anywhere on screen: s + characters + label
  {
    "folke/flash.nvim",
    opts = {},
    keys = {
      {
        "s",
        mode = { "n", "x" },
        function()
          require("flash").jump()
        end,
        desc = "Flash jump",
      },
    },
  },

  -- ysiw" adds, cs"' changes, ds" deletes surrounding characters
  { "kylechui/nvim-surround", event = "VeryLazy", opts = {} },

  -- Highlight TODO/FIXME/NOTE comments; <leader>ft searches them
  {
    "folke/todo-comments.nvim",
    event = "User FilePost",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
    keys = { { "<leader>ft", "<cmd>TodoTelescope<CR>", desc = "telescope find todos" } },
  },
}
