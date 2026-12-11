local M = {}

local groups = {
    "Normal",
    "NormalNC",
    "NormalFloat",
    "FloatBorder",
    "SignColumn",
    "EndOfBuffer",
    "LineNr",
    "CursorLineNr",
    "FoldColumn",
    "WinSeparator",
    "MsgArea",
    "NeoTreeNormal",
    "NeoTreeNormalNC",
    "NeoTreeEndOfBuffer",
}

local function clear_bg()
    for _, name in ipairs(groups) do
        local hl = vim.api.nvim_get_hl(0, { name = name, link = false }) --[[@as vim.api.keyset.highlight]]
        hl.bg = nil
        hl.ctermbg = nil
        vim.api.nvim_set_hl(0, name, hl)
    end
end

function M.setup()
    vim.api.nvim_create_autocmd("ColorScheme", {
        group = vim.api.nvim_create_augroup("TransparentBG", { clear = true }),
        callback = clear_bg,
    })
    clear_bg()
end

return M
