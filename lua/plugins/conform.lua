return {
	{
		"stevearc/conform.nvim",
		config = function()
			require("conform").setup({
				formatters_by_ft = {
					lua = { "stylua" },

					sh = { "beautysh" },
					bash = { "beautysh" },
					zsh = { "beautysh" },

					c = { "clang-format" },
					cpp = { "clang-format" },

					javascript = { "prettier" },
					javascriptreact = { "prettier" },
					typescript = { "prettier" },
					typescriptreact = { "prettier" },
					html = { "prettier" },
					css = { "prettier" },
					scss = { "prettier" },
					less = { "prettier" },
					json = { "prettier" },
					markdown = { "prettier" },
					yaml = { "prettier" },
					graphql = { "prettier" },
					vue = { "prettier" },
					angular = { "prettier" },

					go = { "gofmt" },
				},

				format_on_save = {
					timeout_ms = 500,
					lsp_format = "fallback",
				},
			})
		end,
	},
}
