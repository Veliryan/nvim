return 
{
	{
		'nvim-telescope/telescope.nvim', version = '*',
		dependencies = {
			'nvim-lua/plenary.nvim',
			{
				'nvim-telescope/telescope-fzf-native.nvim', 
				build = 'make' 
			},
			"andrew-george/telescope-themes"
		},
		config = function()
			local builtin = require("telescope.builtin")

			require("telescope").setup()
			require("telescope").load_extension("fzf")
			require("telescope").load_extension("themes")

			vim.keymap.set("n", "<leader>ff", function() builtin.find_files() end, { desc = "Find Files" })
			vim.keymap.set("n", "<leader>fg", function() builtin.live_grep() end, { desc = "Find Grep" })
			vim.keymap.set("n", "<leader>fh", function() builtin.help_tags() end, { desc = "Find Help" })
			vim.keymap.set("n", "<leader>ft", ":Telescope themes<cr>", { desc = "Find Themes" })
		end,
	}
}
