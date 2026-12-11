-- $HOME/.config/nvim/lua/lsp-config.lua

-- Lists
local lsp_list = {
	"lua_ls", -- lua
	"bashls", -- sh, bash, zsh, nu, fish
	"clangd", -- c, c++
	"ts_ls", -- javascript, typescript
	"pylsp", -- python
	"zls", -- zig
	-- "jdtls", -- Java  -- URL Broken -> Manual install requiored (11.12.2026 15:05)
	"kotlin_lsp", -- Kotlin
	"rust_analyzer", -- Rust
}

local fmt_list = {
	"stylua", -- lua
	"beautysh", -- sh, bash, zsh, nu, fish
	"clang-format", -- c, c++, c#, java, json, javascript
	"ts-standard", -- typescript
	"black", -- python
	-- "", -- zig -- There is no formatter (11.12.2026 15:09)
	"ktfmt", -- kotlin
	-- "", -- Rust -- There is no formatter (11.12.2026 15:10)
}

local ensure_installed = {}

for _, lsp in ipairs(lsp_list) do
	table.insert(ensure_installed, lsp)
end

for _, fmt in ipairs(fmt_list) do
	table.insert(ensure_installed, fmt)
end
-- == == == ==

-- Mason
vim.pack.add({
	gh("mason-org/mason.nvim"),
	gh("mason-org/mason-lspconfig.nvim"),
	gh("whoissethdaniel/mason-tool-installer.nvim"),
})
require("mason").setup()
require("mason-lspconfig").setup()
require("mason-tool-installer").setup({
	ensure_installed = ensure_installed,
})
-- == == == ==

-- Manual Lsp Config
-- -- NOTE: This should not be needed if Mason is used to download the lsp servers
vim.lsp.config("jdtls", {
	cmd = { "jdtls" },
})
vim.lsp.enable("jdtls")
-- == == == ==

-- Auto config and activation
vim.pack.add({ gh("neovim/nvim-lspconfig") }) -- Preset Config for pretty much every lsp

require("completion")
local capabilities = require("cmp_nvim_lsp").default_capabilities()
vim.lsp.config("*", { capabilities = capabilities })

for _, lsp in ipairs(lsp_list) do
	vim.lsp.enable(lsp)
end
-- == == == ==
