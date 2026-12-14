-- $HOME/.config/nvim/lua/lspconfigs/sh.lua
-- arch package name: bash-language-server

vim.lsp.config("bash_ls", {
	cmd = { "bash-language-server", "start" },
	filetypes = { "sh", "bash", "zsh", "fish" },
	root_markers = {
		".git"
	},
})

vim.lsp.enable("bash_ls")
