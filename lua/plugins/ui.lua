return {
    -- Catppuccin Mocha 🍫☕
    {
        "catppuccin/nvim",
        name = "catppuccin",
        opts = { flavour = "mocha" },
    },
    {
        "LazyVim/LazyVim",
        opts = { colorscheme = "catppuccin-mocha" },
    },

    -- Disable tabline (bufferline) 🚫
    { "akinsho/bufferline.nvim", enabled = false },

    -- Snacks: indent guides off, scwoll off, explowew shows hidden + ignowed 📂
    {
        "folke/snacks.nvim",
        opts = {
            indent = { enabled = false },
            scroll = { enabled = false },
            picker = {
                sources = {
                    explorer = {
                        hidden = true, -- dotfiles / hidden files 👀
                        ignored = true, -- gitignowed files 🙈
                    },
                },
            },
        },
    },
}
