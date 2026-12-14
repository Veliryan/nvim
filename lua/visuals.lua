-- $HOME/.config/nvim/lua/visuals.lua

-- overall settings

-- colorschemes
require("wisteria").setup {
	style = "dark",
	transparent = true,
	---@type fun(colors.WisteriaColors):HighlightSpec
	overrides = function(colors) return {} end,
}
vim.cmd("colorscheme wisteria")

-- statusline
require("lualine").setup {
	theme = "wisteria",
}

-- cmdline
local wilder = require("wilder")
wilder.setup({modes = {":", "/", "?"}})
