-- Lean keys, under <leader>l so they don't shadow the global <leader> maps.
-- Type unicode with backslash abbreviations in insert mode: \to → →, \a → α.
vim.bo.expandtab = true
vim.bo.shiftwidth = 2
vim.bo.softtabstop = 2

local function map(lhs, cmd, desc)
  vim.keymap.set('n', lhs, '<Cmd>' .. cmd .. '<CR>', { buffer = true, desc = desc })
end

map('K', 'LeanHover', 'Lean hover (types, docs)')
map('<leader>li', 'LeanInfoviewToggle', 'Toggle Lean infoview')
map('<leader>l<Tab>', 'LeanGotoInfoview', 'Jump to Lean infoview')
map('<leader>lr', 'LeanRestartFile', 'Restart Lean server for this file')
map('<leader>ld', 'LeanLineDiagnostics', 'Show errors on this line')
map('<leader>l\\', 'LeanAbbreviationsReverseLookup', 'How do I type this symbol?')
