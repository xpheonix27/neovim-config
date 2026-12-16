return {
	-- 1. Kanagawa (Dragon)
	{
		"rebelot/kanagawa.nvim",
		name = "kanagawa",
		lazy = false,
		priority = 1000,
		config = function()
			require("kanagawa").setup({
				compile = false,
				undercurl = true,
				commentStyle = { italic = true },
				keywordStyle = { italic = true },
				theme = "dragon",
			})
			vim.cmd("colorscheme gruvbox")
		end,
	},

	-- 2. Classic Gruvbox (Ported by ellisonleao) - Configured for Dark Hard
	{
		"ellisonleao/gruvbox.nvim",
		name = "gruvbox",
		lazy = true,
		opts = {
			terminal_colors = true,
			undercurl = true,
			underline = true,
			bold = true,
			italic = { strings = true, emphasis = true, comments = true },
			strikethrough = true,
			contrast = "hard",
			invert_selection = false,
			invert_signs = false,
			transparent_mode = false,
		},
	},

	-- 3. Gruvbox Material (Lua Port by f4z3r)
	{
		"f4z3r/gruvbox-material.nvim",
		name = "gruvbox-material",
		lazy = true,
		opts = {
			contrast = "hard",
			italic = { strings = true, emphasis = true, comments = true },
			transparent_mode = false,
		},
	},

	-- 4. Everforest
	{
		"neanias/everforest-nvim",
		name = "everforest",
		lazy = true,
		opts = {
			background = "hard",
			ui_contrast = "high",
			italics = true,
		},
	},

	-- 5. Catppuccin
	{
		"catppuccin/nvim",
		name = "catppuccin",
		lazy = true,
		opts = { flavour = "mocha" },
	},

	-- 6. Tokyo Night
	{
		"folke/tokyonight.nvim",
		lazy = true,
		opts = { style = "moon" },
	},

	-- 7. Rose Pine
	{
		"rose-pine/neovim",
		name = "rose-pine",
		lazy = true,
		opts = { variant = "main" },
	},
}
