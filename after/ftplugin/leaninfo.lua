-- The Lean infoview pane. <leader>l<Tab> jumps back to the Lean file it's
-- showing, mirroring <leader>l<Tab> in after/ftplugin/lean.lua.
vim.keymap.set('n', '<leader>l<Tab>', function()
  local iv = require('lean.infoview').get_current_infoview()
  if iv then
    iv:jump_to_last_window()
  end
end, { buffer = true, desc = 'Jump back to Lean file' })
