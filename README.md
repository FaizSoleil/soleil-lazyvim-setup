<!-- markdownlint-disable MD001 MD013 -->

# 💤 LazyVim

Basic setups for LazyVim. For cross-machine use.
Refer to the [documentation](https://lazyvim.installhub.io/installation) to get started.

### Setting Up

---

**Required Dependencies:**

- `neovim`: The editor itself. LazyVim needs a recent version built with LuaJIT (check the [requirements page](https://www.lazyvim.org/#%EF%B8%8F-requirements) for the current minimum). Distro packages are often too old, so verify with `nvim --version` and use the official release/AppImage/package manager if needed.
- `git`: lazy.nvim uses it to clone itself and every plugin. Version 2.19.0 or newer is required.
- `C compiler` (`gcc` / `clang`, or `build-essential` on Debian/Ubuntu): Treesitter compiles its syntax parsers locally.
- `tree-sitter-cli`: Newer nvim-treesitter versions use it to build parsers. `:checkhealth` will tell you if it's needed.
- `curl`: Used by plugins and Mason to download files.

**Should-haves:**

- `Nerd Font`: Provides the icons in the UI. Install it and set it as the font in your **terminal emulator** (not in Neovim). Without it you'll see missing-icon boxes.
- `ripgrep` (`rg`): Powers live grep and project-wide text search.
- `fd`: Fast file finding for the fuzzy finder and file pickers.
- `lazygit`: Git TUI used by LazyVim's git keybinds.
- `unzip`, `tar`, `gzip`, `wget`: Mason needs these to download and unpack LSPs, formatters, and linters.
- `Clipboard tool`: `xclip` (X11) or `wl-clipboard` (Wayland) on Linux for system clipboard integration. Not needed on Windows/macOS.
- `Node.js` + `npm`: Many LSPs and tools installed by Mason (TypeScript, JSON, YAML, etc.) depend on it.
- `Language toolchains`: Python, Go, Rust, etc., depending on which `:LazyExtras` you've enabled.

### Install

**Windows (winget / scoop):**

```powershell
winget install Neovim.Neovim Git.Git BurntSushi.ripgrep.MSVC sharkdp.fd JesseDuffield.lazygit OpenJS.NodeJS
# C compiler: e.g. `scoop install mingw` or Zig (`scoop install zig`)
git clone https://github.com/FaizSoleil/soleil-lazyvim-setup.git $env:LOCALAPPDATA\nvim
```

**Debian / Ubuntu:**

```bash
sudo apt install git curl unzip tar gzip build-essential ripgrep fd-find xclip nodejs npm
git clone https://github.com/FaizSoleil/soleil-lazyvim-setup.git ~/.config/nvim
```

### First launch

1. Open `nvim` and wait for lazy.nvim, Treesitter, and Mason to finish installing.
2. Restart Neovim.
3. Run `:checkhealth` and fix any ERROR/WARNING lines (it lists missing tools by name).
4. If plugins drift from the expected versions, run `:Lazy restore` to match `lazy-lock.json`.

### Notes

- Plugins and tools are **not** stored in this repo. They are rebuilt on each machine.
- On Debian/Ubuntu, `fd` installs as `fdfind`. Symlink it: `ln -s $(which fdfind) ~/.local/bin/fd`
