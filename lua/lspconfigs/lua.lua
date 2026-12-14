-- $HOME/.config/nvim/lua/lspconfigs/lua.lua
-- arch package name: lua-language-server

vim.lsp.config("lua_ls", {
	cmd = { "lua-language-server" },
	filetypes = { "lua", "luau" },
	root_markers = {
		".git"
	},
})

vim.lsp.enable("lua_ls")
