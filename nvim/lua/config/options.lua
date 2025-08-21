-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local opt = vim.opt

-- Your custom options
opt.number = true
opt.relativenumber = false
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8

-- prettier
vim.g.lazyvim_prettier_needs_config = false
