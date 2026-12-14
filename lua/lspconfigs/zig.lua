-- $HOME/.config/nvim/lua/lspconfigs/zig.lua
-- arch package name: zls

vim.lsp.config("zls", {
	cmd = { "zls" }, 
	filetypes = { "zig" },
	root_markers = {
		".git"
	}
})

vim.lsp.enable("zls")
