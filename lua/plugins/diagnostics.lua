return {
  "rachartier/tiny-inline-diagnostic.nvim",
  event = "VeryLazy",
  priority = 1000,
  config = function()
    require("tiny-inline-diagnostic").setup({
      preset = "modern", -- VS Code-style rounded badge and tinted background
      options = {
        show_source = {
          enabled = true, -- Shows the LSP name (e.g., lua_ls, clangd)
        },
        multilines = {
          enabled = true, -- Shows errors on all lines, not just your cursor line
          always_show = true,
        },
      },
      -- Optional: uncomment the 3 lines below if you ONLY want errors (no warnings)
      -- severity = {
      --   vim.diagnostic.severity.ERROR,
      -- },
    })

    -- Disable Neovim's built-in virtual text so messages don't duplicate
    vim.diagnostic.config({ virtual_text = false })
  end,
}
