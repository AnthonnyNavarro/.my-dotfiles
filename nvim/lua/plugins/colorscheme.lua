return {
  -- {
  --   "EdenEast/nightfox.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   opts = {
  --     options = {
  --       transparent = true,
  --     },
  --     groups = {
  --       all = {
  --         BlinkCmpSource = { fg = "palette.fg1" },
  --         BlinkCmpLabelDetail = { fg = "palette.fg1" },
  --       },
  --     },
  --   },
  -- },
  --
  -- {
  --   "rebelot/kanagawa.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   config = function()
  --     require("kanagawa").setup({
  --       transparent = true,
  --     })
  --   end
  -- },
  --
  -- {
  --   "navarasu/onedark.nvim",
  --   lazy = false,
  --   priority = 1000,
  -- },
  --
  -- {
  --   "olimorris/onedarkpro.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   opts = {
  --     highlights = {
  --       LspInLayHint = { link = "Comment" },
  --     },
  --   },
  -- },
  --
  -- {
  --   "shaunsingh/nord.nvim",
  --   lazy = false,
  --   priority = 1000,
  -- },
  --
  -- {
  --   "nyoom-engineering/oxocarbon.nvim",
  --   build = false,
  --   lazy = false,
  --   priority = 1000,
  -- },
  --
  -- {
  --   "tiagovla/tokyodark.nvim",
  --   lazy = false,
  --   priority = 1000,
  -- },
  --
  -- {
  --   "vague-theme/vague.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   opts = {
  --     transparent = true,
  --     on_highlights = function(hl, colors)
  --       -- Link C++ classes, structs, and general treesitter types to built-in types
  --       hl["@lsp.type.class"] = { link = "@type.builtin" }
  --       hl["@lsp.type.struct"] = { link = "@type.builtin" }
  --     end,
  --   },
  -- },
  --
  -- {
  --   "bluz71/vim-moonfly-colors",
  --   name = "moonfly",
  --   lazy = false,
  --   priority = 1000,
  -- },
  --
  --
  -- {
  --   "gbprod/nord.nvim",
  --   lazy = false,
  --   priority = 1000,
  -- },
  --
  --
  -- {
  --   "zenbones-theme/zenbones.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   config = function()
  --     vim.g.zenbones_compat = 1
  --   end,
  -- },
  --
  --
  -- {
  --   "wnkz/monoglow.nvim",
  --   lazy = false,
  --   priority = 1000,
  -- },
  --
  -- {
  --   "slugbyte/lackluster.nvim",
  --   lazy = false,
  --   priority = 1000,
  -- },
  --
  -- {
  --   "scottmckendry/cyberdream.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   opts = {
  --     transparent = true,
  --     italic_comments = true,
  --   },
  -- },
  --
  -- {
  --   "folke/tokyonight.nvim",
  --   lazy = false,
  --   priority = 1000,
  --   opts = {
  --     transparent = true,
  --     -- styles = {
  --     --   sidebars = "transparent",
  --     --   floats = "transparent",
  --     -- },
  --   },
  -- },
  --
  -- {
  --   "projekt0n/github-nvim-theme",
  --   name = "github-theme",
  --   lazy = false,
  --   priority = 1000,
  -- },
  --
  -- {
  --   "RRethy/base16-nvim",
  --   lazy = false,
  --   priority = 1000,
  -- },
  --

  {
    "aidyak/tokusa",
    priority = 1000,
    lazy = false,
    opts = {
      transparent = true,
    },
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokusa",
    },
  },
}
