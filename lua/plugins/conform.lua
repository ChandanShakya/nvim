-- Formatter
return {
  "stevearc/conform.nvim",
  ft = { "php", "lua", "html", "css", "javascript", "blade", "typescript", "json", "yaml", "markdown" },
  cmd = { "ConformInfo" },
  keys = {
    { "<leader>f", function() require("conform").format({ async = true }) end, desc = "Format" },
  },
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      php = { "pint" },
      blade = { "blade-formatter" },
      html = { "prettier" },
      css = { "prettier" },
      javascript = { "prettier" },
      typescript = { "prettier" },
      json = { "prettier" },
      yaml = { "prettier" },
      markdown = { "prettier" },
    },
    format_on_save = { timeout_ms = 3000 },
  },
  init = function()
    vim.o.formatexpr = "v:lua.require('conform').formatexpr()"
  end,
}
