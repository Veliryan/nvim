-- $HOME/.config/nvim/lua/lspconfigs/clangd.lua
-- arch package name: clang

vim.lsp.config("clangd", {
	cmd = { "clangd" },
	filetypes = { "c", "cpp" },
	root_markers = {
		".git",
		"Makefile",
	},
})

vim.lsp.enable("clangd")
