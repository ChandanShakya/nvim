# Neovim Config for Laravel/PHP Development

A fast, modern Neovim configuration built for Laravel/PHP development. Uses Neovim 0.11+ native LSP, lazy-loaded plugins, and a clean one-file-per-plugin structure.

## Features

- **Intelephense LSP** with full Laravel/Illuminate stub support
- **Telescope** fuzzy finder with fzf-native (files, grep, buffers, symbols, diagnostics)
- **Treesitter** syntax highlighting for PHP, Blade, Lua, JS/TS, HTML, CSS, and more
- **nvim-cmp** completion with LSP, Copilot, snippets, path, and buffer sources
- **GitHub Copilot** integration via copilot-cmp
- **Gitsigns** for inline git diff markers, hunk staging, and blame
- **conform.nvim** formatting with Pint (PHP), Prettier, Stylua, blade-formatter
- **laravel.nvim** for Artisan commands, route browser, and view finder
- **ToggleTerm** for integrated terminal (floating, horizontal, vertical)
- **which-key** to discover keybindings as you type
- **Native commenting** (built-in `gc`/`gcc` — no plugin needed)
- **Tokyo Night** color scheme

## Requirements

- **Neovim >= 0.11** (tested on 0.12)
- **Git**
- **Node.js** (for Copilot and Intelephense)
- **ripgrep** (`rg`) for Telescope live grep
- **A C compiler** (`gcc` or `clang`) for telescope-fzf-native
- **A Nerd Font** for icons (e.g., JetBrainsMono Nerd Font)

### Formatters (optional, for format-on-save)

```
composer global require laravel/pint         # PHP
npm install -g prettier blade-formatter      # Web + Blade
pacman -S stylua                             # Lua (Arch/CachyOS)
```

### Language Server

```
npm install -g intelephense
```

## Installation

### Backup existing config

```bash
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak
```

### Clone and install

```bash
git clone https://github.com/<your-username>/nvim-config.git ~/.config/nvim
nvim
```

On first launch, lazy.nvim will automatically install all plugins and Treesitter parsers. This takes about 30 seconds.

## Structure

```
nvim/
  init.lua                   -- Entry point: leader key, lazy bootstrap, load config
  lua/
    config/
      lazy.lua               -- lazy.nvim plugin manager setup
      options.lua            -- Editor settings (numbers, tabs, search, clipboard)
      keymaps.lua            -- General keybindings (windows, buffers, scrolling)
    plugins/
      autopairs.lua          -- Auto-close brackets and quotes
      completion.lua         -- nvim-cmp + Copilot
      conform.lua            -- Code formatting (Pint, Prettier, Stylua)
      gitsigns.lua           -- Git diff markers + hunk operations
      indent-blankline.lua   -- Visual indent guides
      lsp.lua                -- Intelephense config + LSP keybindings
      lualine.lua            -- Statusline
      nvim-tree.lua          -- File explorer
      php.lua                -- laravel.nvim (Artisan, routes, views)
      telescope.lua          -- Fuzzy finder
      todo-comments.lua      -- Highlight TODO/FIXME/NOTE
      toggleterm.lua         -- Terminal toggle (floating, horizontal, vertical)
      tokyonight.lua         -- Color scheme
      treesitter.lua         -- Syntax highlighting + parser management
      which-key.lua          -- Keybinding popup helper
```

Each plugin file has a single responsibility. No mixed concerns.

## Keybindings

Leader key is **Space**.

### General

| Key | Action |
|-----|--------|
| `Ctrl-s` | Save file |
| `Space q` | Quit |
| `Space Q` | Quit all (force) |
| `Esc` | Clear search highlight |
| `Space ?` | Show buffer keymaps |

### Window Navigation

| Key | Action |
|-----|--------|
| `Ctrl-h` | Move to left window |
| `Ctrl-j` | Move to lower window |
| `Ctrl-k` | Move to upper window |
| `Ctrl-l` | Move to right window |
| `Ctrl-Up/Down` | Resize window height |
| `Ctrl-Left/Right` | Resize window width |

### Buffers

| Key | Action |
|-----|--------|
| `Shift-l` | Next buffer |
| `Shift-h` | Previous buffer |
| `Space bd` | Delete buffer |

### Find (Telescope)

| Key | Action |
|-----|--------|
| `Space ff` | Find files |
| `Space fg` | Live grep (search in files) |
| `Space fb` | Open buffers |
| `Space fh` | Help tags |
| `Space fr` | Recent files |
| `Space fs` | Document symbols |
| `Space ft` | Find TODOs |
| `Space dd` | Diagnostics |

### File Tree

| Key | Action |
|-----|--------|
| `Space t` | Toggle file tree |
| `Space T` | Focus file tree |

### LSP

| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gi` | Go to implementation |
| `gr` | Find references |
| `gt` | Type definition |
| `K` | Hover documentation |
| `Ctrl-k` | Signature help |
| `Space rn` | Rename symbol |
| `Space ca` | Code action |
| `[d` | Previous diagnostic |
| `]d` | Next diagnostic |
| `Space e` | Show diagnostic float |

### Git

| Key | Action |
|-----|--------|
| `]h` | Next hunk |
| `[h` | Previous hunk |
| `Space gs` | Stage hunk |
| `Space gr` | Reset hunk |
| `Space gu` | Undo stage hunk |
| `Space gp` | Preview hunk |
| `Space gb` | Blame line |
| `Space gd` | Diff this |

### Laravel

| Key | Action |
|-----|--------|
| `Space la` | Artisan command picker |
| `Space lr` | Route browser |
| `Space lv` | View finder |
| `Space ld` | Documentation |

### Editing

| Key | Action |
|-----|--------|
| `J` / `K` (visual) | Move selected lines down / up |
| `Space p` (visual) | Paste without overwriting register |
| `<` / `>` (visual) | Indent and stay in visual mode |
| `J` (normal) | Join lines (cursor stays in place) |
| `Ctrl-d` / `Ctrl-u` | Scroll half page (centered) |
| `n` / `N` | Search next/prev (centered) |

### Formatting

| Key | Action |
|-----|--------|
| `Space a` | Format file (runs on save automatically) |
| `gcc` | Toggle comment (line) |
| `gc` (visual) | Toggle comment (selection) |

### Terminal

| Key | Action |
|-----|--------|
| `Ctrl-\` | Toggle floating terminal |
| `Space tf` | Open floating terminal |
| `Space th` | Open horizontal terminal (12 rows) |
| `Space tv` | Open vertical terminal (60 cols) |
| `Space ts` | Send current line to terminal |
| `Space ta` | Send all lines to terminal |

Inside terminal mode: `Esc` or `jk` to exit, `Ctrl-h/j/k/l` to navigate windows.

### Completion (Insert Mode)

| Key | Action |
|-----|--------|
| `Tab` | Next item / expand snippet |
| `Shift-Tab` | Previous item |
| `Enter` | Confirm selection |

## Plugins

| Plugin | Purpose |
|--------|---------|
| [lazy.nvim](https://github.com/folke/lazy.nvim) | Plugin manager |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | Fuzzy finder |
| [telescope-fzf-native](https://github.com/nvim-telescope/telescope-fzf-native.nvim) | FZF sorter for Telescope |
| [nvim-tree](https://github.com/nvim-tree/nvim-tree.lua) | File explorer |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) | Syntax highlighting |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) | LSP configuration |
| [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) | Completion engine |
| [copilot.lua](https://github.com/zbirenbaum/copilot.lua) | GitHub Copilot |
| [copilot-cmp](https://github.com/fstp/copilot-cmp) | Copilot as completion source |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | Git integration |
| [conform.nvim](https://github.com/stevearc/conform.nvim) | Code formatting |
| [laravel.nvim](https://github.com/adalessa/laravel.nvim) | Laravel tools |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | Statusline |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | Keybinding hints |
| [toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim) | Terminal management |
| [nvim-autopairs](https://github.com/windwp/nvim-autopairs) | Auto-close brackets |
| [indent-blankline](https://github.com/lukas-reineke/indent-blankline.nvim) | Indent guides |
| [todo-comments](https://github.com/folke/todo-comments.nvim) | Highlight TODOs |
| [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) | Color scheme |
| [LuaSnip](https://github.com/L3MON4D3/LuaSnip) | Snippet engine |

## License

MIT
