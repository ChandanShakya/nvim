-- File explorer
return {
  "nvim-tree/nvim-tree.lua",
  cmd = { "NvimTreeToggle", "NvimTreeFocus" },
  keys = {
    { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "Toggle Tree" },
    { "<leader>E", "<cmd>NvimTreeFocus<CR>", desc = "Focus Tree" },
  },
  dependencies = "nvim-tree/nvim-web-devicons",
  opts = {
    view = { width = 35, side = "left" },
    renderer = { indent_markers = { enable = true } },
    filters = { custom = { ".git", "node_modules" } },
    hijack_netrw = true,
  },
}
