 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#101513',
    base02 = '#1a1f1d',
    base03 = '#87938f',
    base04 = '#bdc9c4',
    base05 = '#dfe3e0',
    base06 = '#dfe3e0',
    base07 = '#dfe3e0',
    base08 = '#ffb4ab',
    base09 = '#d0bcff',
    base0A = '#aacec3',
    base0B = '#79d7c1',
    base0C = '#d0bcff',
    base0D = '#79d7c1',
    base0E = '#aacec3',
    base0F = '#c6eadf',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#dfe3e0',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#87938f',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#dfe3e0',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#87938f',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#79d7c1',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#bdc9c4',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#79d7c1' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#aacec3' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#d0bcff' })
  hi('TelescopeSelection',      { fg = '#dfe3e0',          bg = '#1a1f1d' })
  hi('TelescopeSelectionCaret', { fg = '#79d7c1',             bg = '#1a1f1d' })
  hi('TelescopeMatching',       { fg = '#79d7c1',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#dfe3e0',          bg = '#000000' })
  hi('MiniPickBorder',         { fg = '#87938f',             bg = '#000000' })
  hi('MiniPickPrompt',   { fg = '#dfe3e0',          bg = '#000000' })
  hi('MiniPickPromptPrefix',   { fg = '#79d7c1',             bg = '#000000' })
  hi('MiniPickBorderText',    { fg = '#000000',             bg = '#79d7c1' })
  hi('MiniPickMatchCurrent',      { fg = '#dfe3e0',          bg = '#1a1f1d' })
  hi('MiniPickPromptCaret', { fg = '#79d7c1',             bg = '#1a1f1d' })
  hi('MiniPickMatchRanges',       { fg = '#79d7c1',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
