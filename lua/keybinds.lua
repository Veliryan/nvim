-- $HOME/.config/nvim/lua/keybinds.lua

vim.keymap.set('n', '<esc>', '<cmd>nohlsearch<cr>', {desc='Unselect Selected'})
vim.keymap.set('t', '<esc>', '<c-\\><c-n>', {desc='Modechange: T->N'})
vim.keymap.set('n', '<leader>hr', '<cmd>restart<cr>', {desc='Hot Reload'})

vim.keymap.set('n', '<leader>yy', [["+yy]], {desc='Copy Line to System Clipboard'})
vim.keymap.set('v', '<leader>y', [["+y]], {desc='Copy Selected to System Clipboard'})
