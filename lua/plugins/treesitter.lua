--[[
--	Treesitter
--]]
vim.pack.add({
	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/romus204/tree-sitter-manager.nvim",
})
require("nvim-treesitter").setup()
require("tree-sitter-manager").setup({
	auto_install = true,
})
