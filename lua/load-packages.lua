-- from 'nvim-lua/kickstart.nvim'
local telescope_plugins = {
	gh "nvim-lua/plenary.nvim",
	gh "nvim-telescope/telescope-fzf-native.nvim",
	gh "nvim-telescope/telescope-ui-select.nvim",
}

if vim.fn.executable "make" == 1 then
	table.insert(
		telescope_plugins, 
		gh "nvim-telescope/telescope-fzf-native.nvim"
	)
end

-- #HOME/.config/nvim/lua/load-packages.lua
vim.pack.add {
	-- visuals.lua
	-- -- colorschemes
	gh "folke/tokyonight.nvim",
	gh "masisz/wisteria.nvim",

	-- -- statusline
	gh "nvim-lualine/lualine.nvim",

	-- -- cursorline
	gh "rrethy/vim-illuminate",

	-- -- cmdline
	gh "gelguy/wilder.nvim",

	-- file-movement.lua
	-- -- telescope
	gh "nvim-telescope/telescope.nvim",
	-- -- -- dependencies
	telescope_plugins[1],
	telescope_plugins[2],
	telescope_plugins[3],

	-- -- harpoon
	{ src = gh "theprimeagen/harpoon", version = "harpoon2" },
	-- -- -- dependencies
	gh "nvim-lua/plenary.nvim",

	-- -- flash
	gh "folke/flash.nvim",

	-- surround.lua
	gh "nvim-mini/mini.surround",
	gh "nvim-mini/mini.pairs",

	-- documentations.lua 
	-- -- todo-comment
	gh "folke/todo-comments.nvim",
	-- -- -- dependencies
	gh "nvim-lua/plenary.nvim",

	-- -- render-markdown
	gh "meanderingprogrammer/render-markdown.nvim",
	-- -- -- dependencies
	gh "nvim-mini/mini.icons",
	gh "nvim-tree/nvim-web-devicons",
	-- -- -- TreeSitter Parser for md, html, latex and yaml
	

}

