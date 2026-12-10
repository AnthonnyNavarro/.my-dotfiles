-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- Construct the macro safely using Neovim's termcodes and literal strings to handle backslashes
local macro_runProgram = vim.api.nvim_replace_termcodes("<C-_>", true, true, true)
  .. [[./debug_build]]
  -- note: using Lua's [[]] literal strings prevents backslash escape issues
  .. vim.api.nvim_replace_termcodes("<CR>", true, true, true)

-- Assign it to register 'r'
vim.fn.setreg("r", macro_runProgram)

-- Define macro in register 'a'
local leader = vim.g.mapleader or "\\"

local macro_debugWithArgs = leader
  .. "dc"
  .. vim.api.nvim_replace_termcodes("<C-n>", true, true, true)
  .. vim.api.nvim_replace_termcodes("<CR>", true, true, true)

vim.fn.setreg("a", macro_debugWithArgs)

local macro_makeBuild = ":make d" .. vim.api.nvim_replace_termcodes("<CR>", true, true, true) .. leader .. "xq"

vim.fn.setreg("m", macro_makeBuild)
