-- Set leader keys BEFORE lazy.nvim (lazy reads mapleader during setup)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Bootstrap lazy.nvim and load plugins
require("config.lazy")

-- Load general options and keybindings
require("config.options")
require("config.keymaps")
