-- File explorer
return {
  "nvim-tree/nvim-tree.lua",
  cmd = { "NvimTreeToggle", "NvimTreeFocus" },
  keys = {
    { "<leader>t", "<cmd>NvimTreeToggle<CR>", desc = "Toggle Tree" },
    { "<leader>T", "<cmd>NvimTreeFocus<CR>", desc = "Focus Tree" },
  },
  dependencies = "nvim-tree/nvim-web-devicons",
  opts = {
    view = { width = 35, side = "left" },
    renderer = { indent_markers = { enable = true } },
    filters = { custom = { ".git", "node_modules" } },
    hijack_netrw = true,
  },
}
