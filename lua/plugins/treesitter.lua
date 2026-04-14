-- Syntax highlighting and indentation (Treesitter)
return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    -- Register blade filetype
    vim.filetype.add({
      pattern = {
        [".*%.blade%.php"] = "blade",
      },
    })

    -- New nvim-treesitter API (configs module was removed)
    require("nvim-treesitter").setup()

    -- Auto-install missing parsers
    local parsers = {
      "php", "php_only", "lua", "html", "css", "javascript", "typescript",
      "json", "yaml", "markdown", "markdown_inline", "bash", "blade",
      "vim", "vimdoc", "regex",
    }
    local installed = require("nvim-treesitter").get_installed()
    local installed_set = {}
    for _, p in ipairs(installed) do
      installed_set[p] = true
    end
    local to_install = {}
    for _, p in ipairs(parsers) do
      if not installed_set[p] then
        to_install[#to_install + 1] = p
      end
    end
    if #to_install > 0 then
      require("nvim-treesitter").install(to_install)
    end
  end,
}
