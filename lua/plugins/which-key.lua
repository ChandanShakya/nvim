-- Which-key: shows keybinding popups when you press a prefix
return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
			"echasnovski/mini.icons",
		},
		opts = {
			spec = {
				{ "<leader>?", group = "Find" },
				{ "<leader>l", group = "Laravel" },
				{ "<leader>b", group = "Buffer" },
				{ "<leader>c", group = "Code" },
				{ "<leader>g", group = "Git" },
				{ "<leader>d", group = "Diagnostics" },
				{ "<leader>r", group = "Refactor" },
			},
		},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer Keymaps",
			},
		},
	},
}
