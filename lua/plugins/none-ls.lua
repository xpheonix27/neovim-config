return {
	"nvimtools/none-ls.nvim",
	config = function()
		local null_ls = require("null-ls")

		null_ls.setup({
			sources = {
				--Lua
				null_ls.builtins.formatting.stylua,
				--	null_ls.builtins.diagnostics.selene,

				--C/C++
				null_ls.builtins.formatting.clang_format,
				--		null_ls.builtins.diagnostics.cpplint,
				--Python
				--        null_ls.builtins.formatting.ruff,

				--Java
				null_ls.builtins.formatting.google_java_format,
				null_ls.builtins.diagnostics.checkstyle.with({
					extra_args = { "-c", "/goooglr_checks.xml" },
				}),
			},
		})
		vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, {})
	end,
}
