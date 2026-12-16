-- $HOME/.config/nvim/lua/file-movement.lua

-- telescope
require("telescope").setup({
	extension = {
		["ui-select"] = { require("telescope.themes").get_dropdown() }
	}
})

pcall(require('telescope').load_extension, 'fzf')
pcall(require('telescope').load_extension, 'ui-select')

local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files)
vim.keymap.set("n", "<leader>fg", builtin.live_grep)
vim.keymap.set("n", "<leader>fh", builtin.help_tags)
vim.keymap.set("n", "<leader>ft", ":Telescope colorscheme enable_preview=true<cr>")
vim.keymap.set("n", "<leader>fb", builtin.buffers)

vim.keymap.set("n", "<leader>fc", ":Telescope find_files cwd=~/.config/nvim<cr>")
vim.keymap.set("n", "<leader>fp", ":Telescope find_files cwd=" .. get_project_root() .. "<cr>")
		

-- harpoon
local harpoon = require("harpoon")
harpoon:setup()

vim.keymap.set("n", "<leader>ha", function() harpoon:list():add() end)
vim.keymap.set("n", "<leader>he", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)
vim.keymap.set("n", "<leader>hj", function() harpoon:list():next() end)
vim.keymap.set("n", "<leader>hk", function() harpoon:list():prev() end)


vim.keymap.set("n", "<leader>1", function() harpoon:list():select(1) end)
vim.keymap.set("n", "<leader>2", function() harpoon:list():select(2) end)
vim.keymap.set("n", "<leader>3", function() harpoon:list():select(3) end)
vim.keymap.set("n", "<leader>4", function() harpoon:list():select(4) end)
vim.keymap.set("n", "<leader>5", function() harpoon:list():select(5) end)
vim.keymap.set("n", "<leader>6", function() harpoon:list():select(6) end)
vim.keymap.set("n", "<leader>7", function() harpoon:list():select(7) end)
vim.keymap.set("n", "<leader>8", function() harpoon:list():select(8) end)
vim.keymap.set("n", "<leader>9", function() harpoon:list():select(9) end)

-- flash
vim.keymap.set("n", "<leader>j", require("flash").jump)
