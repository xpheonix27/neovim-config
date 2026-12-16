return {
  "stevearc/oil.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = {
    { "-", "<CMD>Oil<CR>", desc = "Open parent directory (Oil)" },
    { "<leader>o", "<CMD>Oil --float<CR>", desc = "Open floating Oil explorer" },
  },
  opts = {
    -- Keep false so neo-tree.nvim remains your default when opening directories
    default_file_explorer = false,
    view_options = {
      show_hidden = true,
    },
    float = {
      padding = 4,
      max_width = 90,
      max_height = 30,
      border = "rounded",
    },
  },
}
