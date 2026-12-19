-- config/keymaps.lua
vim.keymap.set("n", "<esc>", ":nohlsearch<cr>")
vim.keymap.set("t", "<esc>", "<c-\\><c-n>")

vim.keymap.set({"n", "v", "x"}, "<leader>y", [["+y]], { desc = "Copy to System Clipboard" })
vim.api.nvim_create_autocmd('TextYankPost', 
{
	desc = 'Highlight when yanking (copying) text',
	group = vim.api.nvim_create_augroup(
		'kickstart-highlight-yank', 
		{ 
			clear = true 
		}
	),
	callback = function() 
		vim.hl.on_yank() 
	end,
})

vim.keymap.set("n", "<leader>.r", ":restart<cr>", { desc = "Hot Reload" })

vim.keymap.set("n", "u", ":undo<cr>", { desc = "Undo" })
vim.keymap.set("n", "<s-u>", ":redo<cr>", { desc = "Redo" })
