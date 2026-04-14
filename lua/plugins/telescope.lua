-- Fuzzy finder
return {
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  keys = {
    { "<leader>ff", function() require("telescope.builtin").find_files() end, desc = "Find Files" },
    { "<leader>fg", function() require("telescope.builtin").live_grep() end, desc = "Live Grep" },
    { "<leader>fb", function() require("telescope.builtin").buffers() end, desc = "Buffers" },
    { "<leader>fh", function() require("telescope.builtin").help_tags() end, desc = "Help Tags" },
    { "<leader>fr", function() require("telescope.builtin").oldfiles() end, desc = "Recent Files" },
    { "<leader>fs", function() require("telescope.builtin").lsp_document_symbols() end, desc = "Document Symbols" },
    { "<leader>dd", function() require("telescope.builtin").diagnostics() end, desc = "Diagnostics" },
  },
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  config = function()
    local telescope = require("telescope")
    local actions = require("telescope.actions")

    telescope.setup({
      defaults = {
        file_ignore_patterns = { "node_modules", ".git", "vendor", "__pycache__" },
        mappings = { i = { ["<esc>"] = actions.close } },
      },
    })

    pcall(telescope.load_extension, "fzf")
  end,
  init = function()
    -- Open Telescope on empty vim start
    vim.api.nvim_create_autocmd("VimEnter", {
      nested = true,
      callback = function()
        if vim.fn.argc() == 0 then
          vim.defer_fn(function()
            pcall(require("telescope.builtin").find_files)
          end, 100)
        end
      end,
    })
  end,
}
