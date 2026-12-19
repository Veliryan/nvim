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
					cs = { "clang-format" },
					json = { "clang-format" },
					java = { "clang-format" },
					javascript = { "clang-format" },
					angular = { "prettier" },
					css = { "prettier" },
					flow = { "prettier" },
					graphql = { "prettier" },
					html = { "prettier" },
					jsx = { "prettier" },
					less = { "prettier" },
					markdown = { "prettier" },
					scss = { "prettier" },
					vue = { "prettier" },
					yaml = { "prettier" },
					typescript = { "ts-standard" },
					go = { "crlfmt" },
				},
			})

			vim.api.nvim_create_autocmd("BufWritePre", {
				pattern = "*",
				callback = function(args)
					require("conform").format({ bufnr = args.buf })
				end,
			})
		end,
	},
}
