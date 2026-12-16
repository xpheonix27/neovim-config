return {
	-- 1. Keybind popup helper
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			delay = 200,
			replace = {
				key = {
					{ "<Space>", "SPACE" },
					{ "<leader>", "SPACE" },
					{ "<C%-(.+)>", "Ctrl+%1" }, -- Turns <C-n> into Ctrl+n
				},
			},
			triggers = {
				{ "<auto>", mode = "nxso" },
				{ "<C-", mode = { "n", "v" } },
			},
			spec = {
				-- Leader groups
				{ "<leader>f", group = "Find (Telescope)" },
				{ "<leader>c", group = "Code" },
				{ "<leader>g", group = "Git / Format" },
				{ "<leader>r", group = "Rename" },

				-- Single leader shortcuts
				{ "<leader>m", desc = "Split or join code block" },

				-- Explicit descriptions for normal & Ctrl shortcuts
				{ "<C-n>", desc = "Toggle Neo-tree file explorer" },
				{ "<C-p>", desc = "Find files (Telescope)" },
				{ "<C-t>", desc = "Switch colorscheme" },
				{ "gd", desc = "Go to definition" },
				{ "K", desc = "Hover documentation" },
			},
		},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = true })
				end,
				desc = "Show all keymaps (including Ctrl shortcuts)",
			},
		},
	},

	-- 2. Auto-close brackets & quotes
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = true,
	},

	-- 3. Subtle indent guides & active scope highlight
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		opts = {
			indent = { char = "│" },
			scope = { enabled = true },
		},
	},

	-- 4. Floating command line & modern notifications
	{
		"folke/noice.nvim",
		event = "VeryLazy",
		dependencies = {
			"MunifTanjim/nui.nvim",
			"rcarriga/nvim-notify",
		},
		opts = {
			lsp = {
				override = {
					["vim.lsp.util.convert_input_to_markdown_lines"] = true,
					["vim.lsp.util.stylize_markdown"] = true,
					["cmp.entry.get_documentation"] = true,
				},
			},
			presets = {
				bottom_search = false,
				command_palette = true,
				long_message_to_split = true,
				lsp_doc_border = true,
			},
		},
	},

	-- 5. Command-line (:) and search (/) autocomplete with Up/Down arrow navigation
	{
		"hrsh7th/cmp-cmdline",
		event = "CmdlineEnter",
		dependencies = {
			"hrsh7th/nvim-cmp",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-buffer",
		},
		config = function()
			local cmp = require("cmp")

			local cmdline_mapping = cmp.mapping.preset.cmdline({
				["<Down>"] = {
					c = function(fallback)
						if cmp.visible() then
							cmp.select_next_item()
						else
							fallback()
						end
					end,
				},
				["<Up>"] = {
					c = function(fallback)
						if cmp.visible() then
							cmp.select_prev_item()
						else
							fallback()
						end
					end,
				},
				["<CR>"] = {
					c = cmp.mapping.confirm({ select = false }),
				},
			})

			-- Autocomplete for in-file search (/ and ?)
			cmp.setup.cmdline({ "/", "?" }, {
				mapping = cmdline_mapping,
				sources = {
					{ name = "buffer" },
				},
			})

			-- Autocomplete for commands (:) and file paths
			cmp.setup.cmdline(":", {
				mapping = cmdline_mapping,
				sources = cmp.config.sources({
					{ name = "path" },
				}, {
					{ name = "cmdline" },
				}),
			})
		end,
	},
	{
		"abecodes/tabout.nvim",
		event = "InsertCharPre", -- Loads automatically as soon as you start typing
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"L3MON4D3/LuaSnip",
			"hrsh7th/nvim-cmp",
		},
		config = function()
			require("tabout").setup({
				tabkey = "<Tab>", -- Jump forward out of pairs
				backwards_tabkey = "<S-Tab>", -- Jump backward out of pairs
				act_as_tab = true, -- Act as normal <Tab> when not inside a pair
				act_as_shift_tab = false,
				default_tab = "<C-t>",
				default_shift_tab = "<C-d>",
				enable_backwards = true,
				completion = false, -- Lets nvim-cmp handle <Tab> when completion menu is open
				tabouts = {
					{ open = "'", close = "'" },
					{ open = '"', close = '"' },
					{ open = "`", close = "`" },
					{ open = "(", close = ")" },
					{ open = "[", close = "]" },
					{ open = "{", close = "}" },
				},
				ignore_beginning = true, -- Indents normally if cursor is at the start of a line
				exclude = {},
			})
		end,
	},
  {
  "Eandrju/cellular-automaton.nvim",
  cmd = "CellularAutomaton",
  },
}
