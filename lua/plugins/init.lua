return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    opts = require "configs.conform",
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      require("nvchad.configs.lspconfig").defaults()
      require "configs.lspconfig"
    end,
  },

  { import = "nvchad.blink.lazyspec" },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = function()
      local opts = require "nvchad.configs.treesitter"

      opts.ensure_installed = opts.ensure_installed or {}

      local custom_langs = {
        "astro",
        "bash",
        "c",
        "cpp",
        "css",
        "dockerfile",
        "go",
        "html",
        "javascript",
        "json",
        "jsonc",
        "lua",
        "make",
        "markdown",
        "markdown_inline",
        "python",
        "rust",
        "tailwindcss",
        "tsx",
        "typescript",
        "angular",
        "vim",
        "vimdoc",
        "yaml",
      }

      for _, lang in ipairs(custom_langs) do
        if not vim.tbl_contains(opts.ensure_installed, lang) then
          table.insert(opts.ensure_installed, lang)
        end
      end

      return opts
    end,
  },

  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "stylua",
        "typescript-language-server",
        "astro-language-server",
        "html-lsp",
        "eslint_d",
        "jdtls",
        "gopls",
        "rust-analyzer",
        "pyright",
        "ruff",
        "dprint",
        "prettier",
        "prettierd",
        "angular-language-server",
        "denols",
        "deno",
      },
    },
  },

  {
    "mfussenegger/nvim-jdtls",
    ft = "java",
  },
  {
    "neo4j-contrib/cypher-vim-syntax",
    ft = "cypher",
  },
  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      view = {
        width = 40,
      },
    },
  },

  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("nvim-ts-autotag").setup()
    end,
  },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "echasnovski/mini.icons",
    },
    opts = {},
  },

  {
    "junegunn/fzf",
    dir = (vim.env.HOMEBREW_PREFIX or "/opt/homebrew") .. "/opt/fzf",
  },

  {
    "junegunn/fzf.vim",
    dependencies = { "junegunn/fzf" },
    cmd = {
      "Files",
      "GFiles",
      "Buffers",
      "Rg",
      "Lines",
      "BLines",
      "History",
    },
  },
}
