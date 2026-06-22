-- Terminal toggle
return {
  "akinsho/toggleterm.nvim",
  version = "*",
  keys = {
    { "<C-\\>", "<cmd>ToggleTerm<CR>", desc = "Toggle terminal" },
    { "<leader>tf", "<cmd>ToggleTerm direction=float<CR>", desc = "Float terminal" },
    { "<leader>th", "<cmd>ToggleTerm direction=horizontal size=12<CR>", desc = "Horizontal terminal" },
    { "<leader>tv", "<cmd>ToggleTerm direction=vertical size=60<CR>", desc = "Vertical terminal" },
    { "<leader>ts", "<cmd>ToggleTermSendCurrentLine<CR>", desc = "Send line to terminal" },
    { "<leader>ta", "<cmd>ToggleTermSendAllLines<CR>", desc = "Send all lines to terminal" },
  },
  opts = {
    size = function(term)
      if term.direction == "horizontal" then
        return 12
      elseif term.direction == "vertical" then
        return 60
      end
    end,
    open_mapping = [[<C-\>]],
    direction = "float",
    float_opts = {
      border = "rounded",
      width = function()
        return math.floor(vim.o.columns * 0.8)
      end,
      height = function()
        return math.floor(vim.o.lines * 0.8)
      end,
    },
    highlights = {
      FloatBorder = {
        link = "FloatBorder",
      },
    },
    shading_factor = 2,
    start_in_insert = true,
    persist_size = true,
    persist_mode = true,
  },
  config = function(_, opts)
    require("toggleterm").setup(opts)

    function _G.set_terminal_keymaps()
      local map = vim.keymap.set
      local opts = { buffer = 0 }
      map("t", "<Esc>", [[<C-\><C-n>]], opts)
      map("t", "jk", [[<C-\><C-n>]], opts)
      map("t", "<C-h>", [[<C-\><C-n><C-w>h]], opts)
      map("t", "<C-j>", [[<C-\><C-n><C-w>j]], opts)
      map("t", "<C-k>", [[<C-\><C-n><C-w>k]], opts)
      map("t", "<C-l>", [[<C-\><C-n><C-w>l]], opts)
    end

    vim.api.nvim_create_autocmd("TermOpen", {
      group = vim.api.nvim_create_augroup("UserTerminalKeymaps", { clear = true }),
      pattern = "term://*",
      callback = function()
        set_terminal_keymaps()
      end,
    })
  end,
}
