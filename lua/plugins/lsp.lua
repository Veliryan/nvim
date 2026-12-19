return {
	{
		"saghen/blink.cmp",
		version = "1.*",
		dependencies = {
			"rafamadriz/friendly-snippets",
		},
		opts = {
			keymap = {
				preset = "default",
			},

			appearance = {
				nerd_font_variant = "mono",
			},

			completion = {
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 200,
				},
				menu = {
					border = "rounded",
				},
			},

			sources = {
				default = {
					"lsp",
					"path",
					"snippets",
					"buffer",
				},
			},

			snippets = {
				preset = "default",
			},

			signature = {
				enabled = true,
				window = {
					border = "rounded",
				},
			},
		},
	},

	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"saghen/blink.cmp",
		},
		config = function()
			local capabilities = require("blink.cmp").get_lsp_capabilities()

			vim.lsp.config("*", {
				capabilities = capabilities,
			})

			local lsp_servers = {
				"lua_ls",
				"bashls",
				"clangd",
				"gopls",
				"html",
				"cssls",
				"htmx",
				"ts_ls",
				"eslint",
				"jsonls",
			}

			for _, server in ipairs(lsp_servers) do
				vim.lsp.enable(server)
			end
		end,
	},
}
