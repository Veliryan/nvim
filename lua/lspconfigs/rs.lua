-- $HOME/.config/nvim/lua/lspconfig/rs.lua
-- arch package name: rust-analyzer

vim.lsp.config("rs_ls", {
	cmd = { "rust-analyzer" },
	filetypes = { "rust" },
	root_markers = {
		".git"
	}
})

vim.lsp.enable("rs_ls")
