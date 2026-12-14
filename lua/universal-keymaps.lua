-- $HOME/.config/nvim/lua/universal-keymaps.lua

vim.keymap.set("n", "<esc>", ":nohlsearch<cr>")
vim.keymap.set("t", "<esc>", "<c-\\><c-n>")

vim.keymap.set({"n", "v", "x"}, "<leader>y", [["+y]])

vim.keymap.set("n", "<s-u>", ":redo<cr>")

vim.keymap.set("n", "<s-m>", "qm")
vim.keymap.set("n", "m", "@m")

vim.keymap.set("n", "<leader>.c", ":Ex " .. vim.fn.stdpath("config") .. "<cr>")
vim.keymap.set("n", "<leader>.r", ":restart<cr>")

