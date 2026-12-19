return 
{
	{
		"folke/flash.nvim",
		config = function()
			vim.keymap.set("n", "<leader>j", function() require("flash").jump() end)
		end,
	}
}
