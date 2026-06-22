# My Neovim Configuration — Current State

## Core Setup
- **Plugin manager**: lazy.nvim (stable branch)
- **Leader key**: Space
- **Local leader**: Backslash (`\`)
- **Colorscheme**: TokyoNight (night style, italic comments/keywords)
- **Neovim version**: v0.12.3

## Options (`lua/config/options.lua`)
- Line numbers: relative + absolute
- Indentation: 4 spaces (expandtab)
- Search: case-insensitive + smart case, highlight, incremental
- Clipboard: system clipboard (unnamedplus)
- Undo: persistent undo file
- Splits: right + below
- Scrolloff: 8 lines
- Updatetime: 250ms, timeoutlen: 400ms
- Highlight yank: 200ms flash on yank

## Keybindings (`lua/config/keymaps.lua`)
| Key | Mode | Action |
|-----|------|--------|
| Ctrl-h/j/k/l | n | Window navigation |
| Ctrl-Up/Down/Left/Right | n | Window resize |
| Shift-h / Shift-l | n | Previous/next buffer |
| leader+bd | n | Delete buffer |
| J / K | v | Move selection down/up |
| Ctrl-d / Ctrl-u | n | Scroll down/up (centered) |
| n / N | n | Search nav (centered) |
| Esc | n | Clear search highlight |
| leader+p | x | Paste without overwrite |
| Ctrl-s | n/i/v | Save file |
| < / > | v | Indent left/right (stays visual) |
| leader+q / leader+Q | n | Quit / Force quit all |
| J | n | Join lines (keep cursor) |

## Plugins & Config

### LSP (`lua/plugins/lsp.lua`)
- **nvim-lspconfig**: Intelephense for PHP + Blade
  - Stubs: 40+ PHP extensions + Laravel/Illuminate namespaces
  - LSP keymaps: gd, gD, gi, gr, gt, K, Ctrl-k, leader+rn, leader+ca, [d, ]d, leader+e
  - Diagnostics: virtual text, signs, rounded float border

### Completion (`lua/plugins/completion.lua`)
- **nvim-cmp** with sources: nvim_lsp → copilot → luasnip → path → buffer
- **LuaSnip** for snippets
- **Copilot** (zbirenbaum) as completion source only (no inline suggestions)
- Tab/Shift-Tab to navigate, Enter to confirm

### Treesitter (`lua/plugins/treesitter.lua`)
- Parsers: php, php_only, lua, html, css, javascript, typescript, json, yaml, markdown, bash, blade, vim, vimdoc, regex
- Auto-installs missing parsers
- Custom blade filetype detection (`.blade.php`)

### Formatter (`lua/plugins/conform.lua`)
- **conform.nvim**: format-on-save with 3s timeout + LSP fallback
- PHP → pint, Blade → blade-formatter, Lua → stylua
- HTML/CSS/JS/TS/JSON/YAML/Markdown → prettier
- Manual format: leader+a

### Fuzzy Finder (`lua/plugins/telescope.lua`)
- **telescope.nvim** + fzf-native
- Keymaps: leader+ff (files), fg (grep), fb (buffers), fh (help), fr (recent), fs (symbols), dd (diagnostics)
- Opens Telescope on empty vim start
- Ignores: node_modules, .git, vendor, __pycache__

### File Explorer (`lua/plugins/nvim-tree.lua`)
- **nvim-tree.lua**: width 35, left side, indent markers
- Keymaps: leader+t (toggle), leader+T (focus)
- Filters: .git, node_modules

### Git (`lua/plugins/gitsigns.lua`)
- **gitsigns.nvim**: gutter signs (+, ~, _)
- Navigation: ]h / [h
- Actions: leader+gs (stage), leader+gr (reset), leader+gu (undo), leader+gp (preview), leader+gb (blame), leader+gd (diff)

### Laravel (`lua/plugins/php.lua`)
- **laravel.nvim**: artisan picker, routes, views, docs
- Keymaps: leader+la (artisan), leader+lr (routes), leader+lv (views), leader+ld (docs)
- Picker provider: telescope

### UI
- **lualine.nvim**: statusline (mode, branch, diagnostics, diff, filetype, filename)
- **which-key.nvim**: keybinding popups, leader+? for buffer keymaps
- **indent-blankline.nvim**: indent guides with scope
- **nvim-autopairs**: auto-close brackets/quotes, treesitter-aware

### Other
- **todo-comments.nvim**: highlight TODO/FIXME/NOTE, leader+ft to find

## What's NOT in the config
- No debugger (DAP)
- No test runner (neotest)
- No AI chat / Copilot Chat
- No session management
- No tmux integration
- No terminal toggle
- No trouble.nvim (diagnostics list)
- No flash.nvim / hop.nvim (easier motion)
- No mini.nvim suite
- No project.nvim / harpoon (project switching)
- No lsp-lines / virtual text enhancements
- No null-ls / none-ls (extra formatters/linters)
- No PHPStan / Psalm integration
- No blade LSP beyond treesitter
- No DAP for PHP debugging

---

# Prompt for Claude

I have a Neovim config for PHP/Laravel development. Here's what I currently have:

**Stack**: lazy.nvim, Neovim 0.12.3, TokyoNight theme

**LSP**: Intelephense for PHP/Blade with Laravel stubs

**Completion**: nvim-cmp + LuaSnip + Copilot (as completion source only)

**Treesitter**: PHP, Blade, Lua, web stack (auto-installs parsers)

**Formatting**: conform.nvim — pint (PHP), blade-formatter, stylua (Lua), prettier (web). Format-on-save enabled.

**Navigation**: Telescope (files, grep, buffers, symbols, diagnostics), NvimTree file explorer

**Git**: Gitsigns (hunk nav, stage, blame, diff)

**Laravel**: laravel.nvim (artisan picker, routes, views, docs via leader+la/lr/lv/ld)

**UI**: Lualine statusline, Which-Key, indent-blankline, autopairs, todo-comments

**Keybindings**: Space leader, Ctrl-hjkl windows, Shift-hl buffers, centered scroll, visual line move, Ctrl-s save

I want to take my Laravel workflow to the next level. Based on what I have, what plugins, keybindings, and configurations should I add? Specifically:

1. What's missing for a complete Laravel development experience?
2. Are there better alternatives or improvements to my existing plugins?
3. What would speed up my daily Laravel coding the most?
4. Should I add debugging (DAP), testing (neotest), or other dev workflow tools?
5. Any Neovim 0.12 features I'm not taking advantage of?

Please suggest additions with specific plugin names, keybinding ideas, and config snippets I can paste into my setup.
