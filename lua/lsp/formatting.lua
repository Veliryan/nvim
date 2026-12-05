--[[
    LSP Formatter Mason
--]]

vim.pack.add({
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
})

require("mason").setup()

-- Formatters per filetype
local formatters_by_ft = {
	bash = { "beautysh" },
	sh = { "beautysh" },
	zsh = { "beautysh" },
	csh = { "beautysh" },
	ksh = { "beautysh" },
	lua = { "stylua" },
	luau = { "stylua" },
	python = { "black" },
	c = { "clang-format" },
	cpp = { "clang-format" },
	cs = { "clang-format" },
	java = { "clang-format" },
	javascript = { "clang-format" },
	json = { "clang-format" },
	cmake = { "cmakelang" },
	make = { "mbake" },
	toml = { "taplo" },
	yaml = { "yamlfmt" },
}

-- Collect all formatters for Mason
local fmt_ensure_installed = {}

for _, formatters in pairs(formatters_by_ft) do
	for _, formatter in ipairs(formatters) do
		table.insert(fmt_ensure_installed, formatter)
	end
end

require("mason-tool-installer").setup({
	ensure_installed = fmt_ensure_installed,
})

--[[
    LSP Formatting
--]]

vim.pack.add({
	"https://github.com/stevearc/conform.nvim",
})

require("conform").setup({
	notify_on_error = true,

	format_on_save = function(bufnr)
		local enabled_filetypes = {
			lua = true,
		}

		if enabled_filetypes[vim.bo[bufnr].filetype] then
			return { timeout_ms = 500 }
		end
	end,

	default_format_opts = {
		lsp_format = "fallback",
	},

	formatters_by_ft = formatters_by_ft,
})

vim.keymap.set({ "n", "v" }, "<leader>=", function()
	require("conform").format({ async = true })
end, {
	desc = "Format File",
})
