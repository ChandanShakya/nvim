-- Laravel/PHP development tools
return {
  {
    "adalessa/laravel.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "tpope/vim-dotenv",
      "nvim-neotest/nvim-nio",
    },
    cmd = { "Laravel" },
    keys = {
      { "<leader>la", function() Laravel.pickers.artisan() end, desc = "Laravel: Artisan" },
      { "<leader>lr", function() Laravel.pickers.routes() end, desc = "Laravel: Routes" },
      { "<leader>lv", function() Laravel.commands.run("view:finder") end, desc = "Laravel: Views" },
      { "<leader>ld", function() Laravel.run("artisan docs") end, desc = "Laravel: Documentation" },
    },
    opts = {
      features = {
        pickers = {
          provider = "telescope",
        },
      },
    },
  },
}
