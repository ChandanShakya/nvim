-- Statusline
return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  dependencies = "nvim-tree/nvim-web-devicons",
  opts = {
    options = {
      theme = "tokyonight",
      component_separators = "",
      globalstatus = true,
    },
    sections = {
      lualine_a = { "mode" },
      lualine_b = { "branch" },
      lualine_c = { "diagnostics", "filetype", "filename" },
      lualine_x = { "diff" },
      lualine_y = { "progress" },
      lualine_z = { "location" },
    },
  },
}
