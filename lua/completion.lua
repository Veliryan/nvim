-- $HOME/.config/nvim/lua/completion.lua
-- This file was created using AI --

vim.pack.add({
	gh("hrsh7th/nvim-cmp"),
	gh("hrsh7th/cmp-nvim-lsp"),
	gh("hrsh7th/cmp-buffer"),
	gh("hrsh7th/cmp-path"),
	gh("hrsh7th/cmp-cmdline"),
	gh("L3MON4D3/LuaSnip"),
	gh("saadparwaiz1/cmp_luasnip"),
})

local cmp = require("cmp")
local luasnip = require("luasnip")

-- Completion options
vim.opt.completeopt = { "menu", "menuone", "noselect" }

-- Check if there are words before the cursor
local function has_words_before()
	local cursor = vim.api.nvim_win_get_cursor(0)
	local line = vim.api.nvim_get_current_line()
	local col = cursor[2]

	return col > 0 and not line:sub(col, col):match("%s")
end

cmp.setup({

	-- Snippet engine
	snippet = {
		expand = function(args)
			luasnip.lsp_expand(args.body)
		end,
	},

	-- Completion windows
	window = {
		completion = cmp.config.window.bordered(),
		documentation = cmp.config.window.bordered(),
	},

	-- Completion behavior
	completion = {
		completeopt = "menu,menuone,noinsert",
	},

	preselect = cmp.PreselectMode.None,

	-- Key mappings
	mapping = cmp.mapping.preset.insert({

		-- Documentation scrolling
		["<C-b>"] = cmp.mapping.scroll_docs(-4),
		["<C-f>"] = cmp.mapping.scroll_docs(4),

		-- Manually trigger completion
		["<C-Space>"] = cmp.mapping.complete(),

		-- Close completion menu
		["<C-e>"] = cmp.mapping.abort(),

		-- Confirm selected item
		["<CR>"] = cmp.mapping.confirm({
			select = false,
		}),

		-- Next item / Expand or jump snippet
		["<Tab>"] = cmp.mapping(function(fallback)
			if cmp.visible() then
				cmp.select_next_item()
			elseif luasnip.expand_or_locally_jumpable() then
				luasnip.expand_or_jump()
			elseif has_words_before() then
				cmp.complete()
			else
				fallback()
			end
		end, { "i", "s" }),

		-- Previous item / Jump backwards in snippet
		["<S-Tab>"] = cmp.mapping(function(fallback)
			if cmp.visible() then
				cmp.select_prev_item()
			elseif luasnip.jumpable(-1) then
				luasnip.jump(-1)
			else
				fallback()
			end
		end, { "i", "s" }),
	}),

	-- Completion sources
	sources = cmp.config.sources({

		-- Primary sources
		{
			name = "nvim_lsp",
			priority = 1000,
		},
		{
			name = "luasnip",
			priority = 750,
		},
		{
			name = "path",
			priority = 500,
		},
	}, {

		-- Fallback sources
		{
			name = "buffer",
			keyword_length = 3,
			priority = 250,
		},
	}),

	-- Completion item formatting
	formatting = {
		fields = { "kind", "abbr", "menu" },

		format = function(entry, item)
			local source_names = {
				nvim_lsp = "[LSP]",
				luasnip = "[Snippet]",
				path = "[Path]",
				buffer = "[Buffer]",
			}

			item.menu = source_names[entry.source.name] or ""
			return item
		end,
	},

	experimental = {
		ghost_text = false,
	},
})

-- Search completion: / and ?
cmp.setup.cmdline({ "/", "?" }, {
	mapping = cmp.mapping.preset.cmdline(),

	sources = {
		{ name = "buffer" },
	},
})

-- Command-line completion: :
cmp.setup.cmdline(":", {
	mapping = cmp.mapping.preset.cmdline(),

	sources = cmp.config.sources({
		{ name = "path" },
	}, {
		{ name = "cmdline" },
	}),

	matching = {
		disallow_symbol_nonprefix_matching = false,
	},
})
