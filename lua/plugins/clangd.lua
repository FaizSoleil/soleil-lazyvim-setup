-- this is to point nvim to the clangd location
-- clangd is used for c/c++, I don't really get what exactly it's used for...
-- but without it, default libraries (stdio, iostream, string, etc.) isn't recognized and the editor would call the things from it undefined

return {
    "neovim/nvim-lspconfig",
    opts = {
        servers = {
            clangd = {
                cmd = { "clangd", "--query-driver=**" }, -- apparently, "--query-driver=**"" allows clangd to use compilers like g++ to get its libraries, basically solving the problem I said at the top.
            },
        },
    },
}

