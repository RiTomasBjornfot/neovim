# Neovim setup (lazy.nvim)

This folder contains a minimal Neovim config using `lazy.nvim` with NerdTree, Telescope, Treesitter, Julia support, lualine, and Rust LSP without auto-completion popups. Steps below reproduce the current setup on Neovim v0.11.5.

## Prereqs
- Git installed.
- Neovim v0.11.x.
- For Rust LSP: `rustup component add rust-analyzer` (ensure `rust-analyzer` is on `PATH`).
- Optional: build tools (for `telescope-fzf-native`’s `make` step).

## Install
1. Clone lazy.nvim (if missing):
   ```bash
   git clone --filter=blob:none https://github.com/folke/lazy.nvim ~/.local/share/nvim/lazy/lazy.nvim
   ```
2. Place `init.lua` in `~/.config/nvim/` (already present in this folder).
3. Start Neovim and sync plugins:
   ```vim
   :Lazy sync
   ```
4. Restart Neovim after installs complete.

## Key features
- **Leader**: `<Space>` (`<Space>e` toggles NerdTree).
- **Search**: `/` and `*` highlight with match counts.
- **Clipboard**: yanks use system clipboard (`unnamedplus`).
- **Save**: `<C-s>` in normal/insert/visual writes the buffer.
- **Line numbers**: enabled.
- **Colorscheme**: Tokyonight (with Gruvbox and Catppuccin available).
- **Telescope**: `<Space>ff` find files, `<Space>fg` / `<Space>t` live grep, `<Space>fb` buffers, `<Space>fh` help tags.
- **Lualine**: minimal (mode, branch, full filename path, current working dir on the right) with no icons or separators.
- **Rust LSP**: auto-starts rust-analyzer on Rust files, with keymaps:
  - `K` hover
  - `<leader>rn` rename
  - `<leader>ca` code action
  - `gd` definition
  - `gr` references
  - `gI` implementation
  - `<leader>f` format

## Treesitter languages
Parsers ensured for: `python`, `julia`, `rust`, `lua`, `vim`, `vimdoc`, `query`.

## Optional tweaks
- Switch colorscheme: `:colorscheme gruvbox` or `:colorscheme catppuccin`.
- Add more plugins inside `require("lazy").setup({ ... })` in `init.lua`.

## Copying to another Debian/Raspberry Pi
- You can copy this folder to `~/.config/nvim` on another machine, clone `lazy.nvim`, then run `:Lazy sync` (per steps above).
- Install Git and build tools (`make`, compiler) for `telescope-fzf-native`.
- Install `rust-analyzer` (`rustup component add rust-analyzer`) on the target.
- Clipboard (`unnamedplus`) needs a provider: e.g. `xclip`/`xsel` on X11 or Wayland clipboard tools.
- If `~/.local/share/nvim/lazy/lazy.nvim` already exists, you can skip the clone step; plugins will download on first `:Lazy sync`.
