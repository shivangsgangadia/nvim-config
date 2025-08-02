-- Install lazylazy
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({

  -- Color schemea
  { "catppuccin/nvim", as = "catppuccin" },

  {
      "olimorris/onedarkpro.nvim",
      priority = 1000, -- Ensure it loads first
  },

  {
    "gbprod/nord.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("nord").setup({})
      vim.cmd.colorscheme("nord")
    end,
  },
  install = {
    colorscheme = { "nord" },
  },

  {'marko-cerovac/material.nvim'},

  {
      'ribru17/bamboo.nvim',
      lazy = false,
      priority = 1000,
      config = function()
        require('bamboo').setup {
          -- optional configuration here
        }
        require('bamboo').load()
      end,
    },

  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    options = {theme = 'powerline_dark'}
  },

  -- Comment code
  {
    'terrortylor/nvim-comment',
    config = function()
      require("nvim_comment").setup({ create_mappings = false })
    end
  },

  -- Visualize buffers as tabs
  {'akinsho/bufferline.nvim', version = "*", dependencies = 'nvim-tree/nvim-web-devicons'},

  -- LSP
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
        ensure_installed = { "clangd", },
    },
    dependencies = {
        {
            "mason-org/mason.nvim",
            opts = {} 
        },
        "neovim/nvim-lspconfig",
    },
  },

  -- GIT
  {
      "tpope/vim-fugitive"
  },

  {
      "rbong/vim-flog",
      lazy = true,
      cmd = { "Flog", "Flogsplit", "Floggit" },
      dependencies = {
        "tpope/vim-fugitive",
      },
  }

})

