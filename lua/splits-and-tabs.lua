-- $HOME/.config/nvim/lua/splits-and-tabs.lua

-- splits
-- -- basic settings
vim.o.splitright = true
vim.o.splitbelow = true

-- -- movement
vim.keymap.set("n", "<leader>wh", "<c-w>h")
vim.keymap.set("n", "<leader>wj", "<c-w>j")
vim.keymap.set("n", "<leader>wk", "<c-w>k")
vim.keymap.set("n", "<leader>wl", "<c-w>l")

-- -- creating splits
vim.keymap.set("n", "<leader>wv", ":vs<cr>")
vim.keymap.set("n", "<leader>ws", ":sp<cr>")
vim.keymap.set("n", "<leader>wt", ":vs | term<cr>:startinsert<cr>")

-- tabs
-- -- creation and deletion
vim.keymap.set("n", "<leader>tn", ":tabnew<cr>")
vim.keymap.set("n", "<leader>tc", ":bdelete<cr>")
vim.keymap.set("n", "<leader>tt", ":tabnew | term<cr>:startinsert<cr>")

-- -- movement
vim.keymap.set("n", "<leader>th", ":tabprevious<cr>")
vim.keymap.set("n", "<leader>tl", ":tabnext<cr>")
