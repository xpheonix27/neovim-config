return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	config = function()
		local config = require("nvim-treesitter")
		config.setup()
		config.install({ "lua", "c", "java", "python", "cpp" })
		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "lua", "c", "java", "python", "cpp" },
			callback = function()
				pcall(vim.treesitter.start)
				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
		vim.cmd("syntax on")
	end,
}
