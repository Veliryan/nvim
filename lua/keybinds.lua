-- $HOME/.config/nvim/lua/keybinds.lua

-- Overall
vim.keymap.set('n', '<esc>', '<cmd>nohlsearch<cr>', {desc='Unselect Selected'})
vim.keymap.set('t', '<esc>', '<c-\\><c-n>', {desc='Modechange: T->N'})
vim.keymap.set('n', '<leader>hr', '<cmd>restart<cr>', {desc='Hot Reload'})

-- Copy to System Clipboard
vim.keymap.set('n', '<leader>y', [["+yy]], {desc='Copy Line to System Clipboard'})
vim.keymap.set('v', '<leader>y', [["+y]], {desc='Copy Selected to System Clipboard'})

-- Undo Redo
vim.keymap.set('n', 'u', '<cmd>undo<cr>', {desc='Undo'})
vim.keymap.set('n', '<s-u>', '<cmd>redo<cr>', {desc='Redo'})

-- Easy Makro
vim.keymap.set('n', '<s-m>', 'qm', {desc='Start Quick Makro'})
vim.keymap.set('n', 'm', '@m', {desc='Use Quick Makro'})
