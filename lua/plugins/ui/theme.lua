-- Конфигурация темы Catppuccin (минимальная)
return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		version = "*",
		lazy = false,
		priority = 1000,
		config = function()
			require("catppuccin").setup({
				flavour = "mocha", -- или "latte", "frappe", "macchiato"
				integrations = {
					treesitter = true,
					native_lsp = true,
					lsp_trouble = true,
					cmp = true,
					gitsigns = true,
					telescope = true,
					nvimtree = true,
					which_key = true,
					indent_blankline = {
						enabled = true,
						scope_color = "lavender",
					},
					neotree = true,
					mini = true,
					lualine = true,
				},
			})
			vim.cmd.colorscheme("catppuccin")
		end,
	},
}
