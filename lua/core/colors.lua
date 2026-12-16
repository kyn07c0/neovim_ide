-- Настройки цветов

local function setup_indent_highlight()
	local colors = {
		red = "#f38ba8", -- Catppuccin red
		yellow = "#f9e2af", -- Catppuccin yellow
		blue = "#89b4fa", -- Catppuccin blue
		orange = "#fab387", -- Catppuccin peach
		green = "#a6e3a1", -- Catppuccin green
		violet = "#cba6f7", -- Catppuccin mauve
		cyan = "#89dceb", -- Catppuccin sky
	}

	vim.api.nvim_set_hl(0, "RainbowRed", { fg = colors.red })
	vim.api.nvim_set_hl(0, "RainbowYellow", { fg = colors.yellow })
	vim.api.nvim_set_hl(0, "RainbowBlue", { fg = colors.blue })
	vim.api.nvim_set_hl(0, "RainbowOrange", { fg = colors.orange })
	vim.api.nvim_set_hl(0, "RainbowGreen", { fg = colors.green })
	vim.api.nvim_set_hl(0, "RainbowViolet", { fg = colors.violet })
	vim.api.nvim_set_hl(0, "RainbowCyan", { fg = colors.cyan })
end

setup_indent_highlight()

vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "*",
	callback = setup_indent_highlight,
	desc = "Перезагрузка подсветки indent-blankline",
})
print("✓ Настройки цветов загружены")
