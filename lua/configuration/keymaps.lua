--[[
--	Keymap leader
--]]
vim.g.mapleader = " "
vim.g.maplocalleader = " "

--[[
--	Keymap BasicQOL
--]]
vim.keymap.set("n", "<esc>", "<cmd>nohlsearch<cr>")
vim.keymap.set("t", "<esc>", "<c-\\><c-n>")
vim.keymap.set("n", "<c-s>", "<cmd>write<cr>")
vim.keymap.set("n", "<c-q>", "<cmd>quit<cr>")
vim.keymap.set("n", "<c-r>", "<cmd>restart<cr>")

--[[
--	Keymap Copying
--]]
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "Copy to Clipboard" })
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})

--[[
--	Keymap Motion
--]]
vim.keymap.set("n", "<s-h>", "0")
vim.keymap.set("n", "<s-j>", "<c-d>")
vim.keymap.set("n", "<s-k>", "<c-u>")
vim.keymap.set("n", "<s-l>", "$")

--[[
--	Keymap Splits
--]]
vim.keymap.set("n", "<c-s><c-v>", "<cmd>vsplit<cr>")
vim.keymap.set("n", "<c-s><c-h>", "<cmd>split<cr>")
vim.keymap.set("n", "<c-h>", "<c-w><c-h>")
vim.keymap.set("n", "<c-j>", "<c-w><c-j>")
vim.keymap.set("n", "<c-k>", "<c-w><c-k>")
vim.keymap.set("n", "<c-l>", "<c-w><c-l>")
