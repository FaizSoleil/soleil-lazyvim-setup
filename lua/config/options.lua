-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Animations & smooth scroll off (snacks handles both)
vim.g.snacks_animate = false

-- Autoformat off
vim.g.autoformat = false

-- No relative numbers, wrap on, no conceal, no spell
vim.opt.relativenumber = false
vim.opt.wrap = true
vim.opt.conceallevel = 0
vim.opt.spell = false

-- Tabline hidden
vim.opt.showtabline = 0
