-- Вертикальные линии для уровней отступов (indent guides)
return {
	"lukas-reineke/indent-blankline.nvim",
	event = "VeryLazy",
	config = function()
		local ibl = require("ibl")
		-- Цвета из палитры Catppuccin (mocha)
		-- Для других вкусов (latte, frappe, macchiato) цвета будут другими
		local indent_fg = "#45475A" -- Surface0
		local scope_fg = "#CBA6F7" -- Lavender (для подсветки текущего контекста)

		-- Настраиваем highlight-группы ДО вызова setup
		vim.api.nvim_set_hl(0, "IblIndent", { fg = indent_fg, nocombine = true })
		vim.api.nvim_set_hl(0, "IblScope", { fg = scope_fg, bold = true, nocombine = true })
		vim.api.nvim_set_hl(0, "IblWhitespace", { fg = indent_fg, nocombine = true })

		ibl.setup({
			enabled = true,
			indent = {
				char = "▏",
				highlight = "IblIndent",
			},
			scope = {
				enabled = true,
				char = "▎",
				highlight = "IblScope",
				show_start = false,
				show_end = false,
			},
			whitespace = {
				highlight = "IblWhitespace",
				remove_blankline_trail = true,
			},
			exclude = {
				filetypes = {
					"help",
					"startuptime",
					"neo-tree",
					"lazy",
					"mason",
					"notify",
					"noice",
					"lspinfo",
					"TelescopePrompt",
				},
				buftypes = {
					"terminal",
					"nofile",
					"quickfix",
					"prompt",
				},
			},
		})
	end,
}
