--[[
--	LSP Prerequisit
--]]
vim.pack.add { "https://github.com/neovim/nvim-lspconfig" }


--[[
--	LSP Server Configuration
--	Manual Server Installaion / Configuration
--]]
local servers = {}

table.insert(servers, "lua_ls")
vim.lsp.config("lua_ls", {
	cmd = { "lua-language-server" },
	filetypes = { "lua" },
})

table.insert(servers, "clangd")
vim.lsp.config("clangd", {
	cmd = {"clangd"},
	filetypes = { "c", "cpp" }
})


--[[
--	LSP Server Mason
--]]
vim.pack.add {
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
}

require("mason").setup()
require("mason-lspconfig").setup({automatic_enable = false})

local lsp_ensure_installed = {

}

require("mason-tool-installer").setup({ensure_installed = lsp_ensure_installed})

for _, lsp in ipairs(lsp_ensure_installed) do
	vim.lsp.config(lsp)
	vim.lsp.enable(lsp)
end


--[[
--	LSP Server Enable
--]]

for _, server in ipairs(servers) do
	vim.lsp.enable(server)
end


--[[
--	LSP Server Keymap
--]]
vim.keymap.set("n", "gl", vim.diagnostic.open_float)

vim.o.autocomplete = true

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
		if client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, ev.buf, {autotrigger = false})
		end
	end,
})

vim.opt.complete:append("o")
vim.opt.completeopt = { "menuone", "noselect" }

vim.o.pumheight = 5
vim.o.pumborder = "rounded"

--[[
--  Autocomplete Keymaps
--]]

vim.keymap.set("i", "<M-j>", function()
	if vim.fn.pumvisible() == 1 then
		return "<C-n>"
	end
	return "<M-j>"
end, { expr = true, replace_keycodes = true })

vim.keymap.set("i", "<M-k>", function()
	if vim.fn.pumvisible() == 1 then
		return "<C-p>"
	end
	return "<M-k>"
end, { expr = true, replace_keycodes = true })

vim.keymap.set("i", "<M-l>", function()
	if vim.fn.pumvisible() == 1 then
		return "<C-y>"
	end
	return "<M-l>"
end, { expr = true, replace_keycodes = true })
