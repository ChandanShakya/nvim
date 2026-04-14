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
      { "<leader>la", function() require("laravel").pickers.artisan() end, desc = "Laravel: Artisan" },
      { "<leader>lr", function() require("laravel").pickers.routes() end, desc = "Laravel: Routes" },
      { "<leader>lv", function() require("laravel").commands.run("view:finder") end, desc = "Laravel: Views" },
      { "<leader>ld", function() require("laravel").run("artisan docs") end, desc = "Laravel: Documentation" },
    },
    ft = { "php", "blade" },
    opts = {
      features = {
        pickers = {
          providers = "telescope",
        },
      },
    },
  },
}
