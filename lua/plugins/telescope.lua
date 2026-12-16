return {
	{
		"nvim-telescope/telescope.nvim",
		verison = "0.2.2",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{
				"nvim-telescope/telescope-fzf-native.nvim",
				build = "make",
			},
		},
		config = function()
			local builtin = require("telescope.builtin")
			vim.keymap.set("n", "<C-p>", function()
				builtin.find_files({ hidden = true })
			end, {})
			vim.keymap.set("n", "<leader>fg", function()
				builtin.live_grep({
					additional_args = function()
						return { "--hidden", "--glob", "!**/.git/*" }
					end,
				})
			end, {})

			vim.keymap.set("n", "<C-t>", function()
				builtin.colorscheme({
					enable_preview = true,
					colors = {
						"kanagawa-dragon",
						"gruvbox",
						"gruvbox-material",
						"everforest",
						"catppuccin-mocha",
						"tokyonight-moon",
						"rose-pine",
					},
				})
			end, { desc = "Switch themes with live preview" })
		end,
	},
	{
		"nvim-telescope/telescope-ui-select.nvim",
		config = function()
			require("telescope").setup({
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown({}),
					},
				},
			})
			require("telescope").load_extension("ui-select")
		end,
	},
}
