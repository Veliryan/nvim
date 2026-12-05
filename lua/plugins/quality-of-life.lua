--[[
--	Gitsigns
--]]
vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })
local gitsigns = require("gitsigns")
gitsigns.setup({
	signs = {
		add = { text = "+" }, ---@diagnostic disable-line: missing-fields
		change = { text = "~" }, ---@diagnostic disable-line: missing-fields
		delete = { text = "_" }, ---@diagnostic disable-line: missing-fields
		topdelete = { text = "‾" }, ---@diagnostic disable-line: missing-fields
		changedelete = { text = "~" }, ---@diagnostic disable-line: missing-fields
	},
})
--[[
--	gitdiffs - unified
--]]
vim.pack.add({ "https://github.com/axkirillov/unified.nvim" })
require("unified").setup()
vim.keymap.set("n", "<leader>go", "<cmd>Unified<cr>", { desc = "Git Open Diff" })
vim.keymap.set("n", "<leader>gq", "<cmd>Unified reset<cr>", { desc = "Git Close Diff" })

--[[
--	Whichkey
--]]
vim.pack.add({ "https://github.com/folke/which-key.nvim" })
require("which-key").setup({
	-- Delay between pressing a key and opening which-key (milliseconds)
	delay = 0,
	icons = { mappings = vim.g.have_nerd_font },
	-- Document existing key chains
	spec = {
		{ "<leader>s", group = "[S]earch", mode = { "n", "v" } },
		{ "<leader>t", group = "[T]oggle" },
		{ "<leader>h", group = "Git [H]unk", mode = { "n", "v" } }, -- Enable gitsigns recommended keymaps first
		{ "gr", group = "LSP Actions", mode = { "n" } },
	},
})

--[[
--	Todo
--]]
vim.pack.add({ "https://github.com/folke/todo-comments.nvim" })
require("todo-comments").setup({ signs = false })

--[[
--	Flash
--]]
vim.pack.add({
	"https://github.com/folke/flash.nvim",
})
vim.keymap.set("n", "<leader>j", function()
	require("flash").jump()
end)

--[[
--	Mini Collection
--]]
vim.pack.add({
	"https://github.com/nvim-mini/mini.icons",
	"https://github.com/nvim-mini/mini.ai",
	"https://github.com/nvim-mini/mini.surround",
	"https://github.com/nvim-mini/mini.statusline",
	"https://github.com/nvim-mini/mini.pairs",
	"https://github.com/nvim-mini/mini.comment",
	"https://github.com/nvim-mini/mini.cursorword",
})

-- Mini Icons
if vim.g.have_nerd_font then
	require("mini.icons").setup()
	MiniIcons.mock_nvim_web_devicons()
end

-- Mini AI (Around/Inside)
require("mini.ai").setup({
	-- NOTE: Avoid conflicts with the built-in incremental selection mappings on Neovim>=0.12 (see `:help treesitter-incremental-selection`)
	mappings = {
		around_next = "aa",
		inside_next = "ii",
	},
	n_lines = 500,
})

-- Mini Surround
require("mini.surround").setup()

-- Mini Statusline
local statusline = require("mini.statusline")
statusline.setup({ use_icons = vim.g.have_nerd_font })
statusline.selection_location = function()
	return "%2l:%-2v"
end

-- Mini Pairs
require("mini.pairs").setup()

-- Mini Comment
require("mini.comment").setup()

-- Mini Cursorword
require("mini.cursorword").setup()
