return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  dependencies = {
    "MaximilianLloyd/ascii.nvim",
    dependencies = { "MunifTanjim/nui.nvim" },
  },
  ---@type snacks.Config
  opts = function(_, opts)
    local ascii = require("ascii")

    opts.bigfile = { enabled = true }
    opts.dashboard = {
      enabled = true,
      preset = {
        header = table.concat(ascii.art.text.neovim.sharp, "\n"),
      },
    }
    opts.explorer = { enabled = true }
    opts.indent = { enabled = true }
    opts.input = { enabled = true }
    opts.picker = { enabled = true }
    opts.notifier = { enabled = true }
    opts.quickfile = { enabled = true }
    opts.scope = { enabled = true }
    opts.scroll = { enabled = true }
    opts.statuscolumn = { enabled = true }
    opts.words = { enabled = true }
  end,
}
