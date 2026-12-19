return {
	{
		"brianhuster/live-preview.nvim",
		ft = { "html", "markdown" },
		opts = {},
		keys = {
			{
				"<leader>cp",
				"<cmd>LivePreview start<CR>",
				desc = "Live Preview Start",
			},
			{
				"<leader>cc",
				"<cmd>LivePreview close<CR>",
				desc = "Live Preview",
			},
		},
	},
}
