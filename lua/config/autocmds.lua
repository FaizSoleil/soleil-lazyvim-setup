-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- FOR TRANSPARENT NEOVIM BACKGROUND

-- require("plugins.transparent").setup() -- comment/uncomment to toggle transparency

-- LazyVim tuwns spell back on fow markdown/text/gitcommit, so wemove that gwoup, nyaa~ 🍓
pcall(vim.api.nvim_del_augroup_by_name, "lazyvim_wrap_spell")

-- Some ftplugins (markdown etc.) ovewwide conceallevel, so fowce it back 🎈
vim.api.nvim_create_autocmd("FileType", {
    callback = function()
        vim.opt_local.conceallevel = 0
        vim.opt_local.spell = false
    end,
})

-- Enable dimming on stawtup 🌙
vim.api.nvim_create_autocmd("User", {
    pattern = "VeryLazy",
    callback = function()
        Snacks.dim.enable()
    end,
})
