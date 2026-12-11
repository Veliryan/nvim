-- $HOME/.config/nvim/lua/general-plugins.lau

-- Basic Quality of Life Plugins
vim.pack.add { gh 'folke/which-key.nvim' }
require('which-key').setup {
	spec = {
		{ '<leader>f', group = '[F]ind', mode = { 'n', 'v' } },
		{ '<leader>t', group = '[T]oggle' },
		{ '<leader>h', group = '[H]ot', mode = { 'n', 'v' } },
		{ 'gr', group = 'LSP Actions', mode = { 'n' } },
	},
}

vim.pack.add { gh 'folke/todo-comments.nvim' }
require('todo-comments').setup()

vim.pack.add { gh 'folke/flash.nvim' }
vim.keymap.set('n', '<leader>j', require('flash').jump, {desc='Jump'})

vim.pack.add { gh 'sschleemilch/slimline.nvim' }
require('slimline').setup()

vim.pack.add { gh 'nvim-mini/mini.ai' }
require('mini.ai').setup()

vim.pack.add { gh 'nvim-mini/mini.surround' }
require('mini.surround').setup()

vim.pack.add { gh 'nvim-mini/mini.pairs' }
require('mini.pairs').setup()

vim.pack.add { gh 'nvim-mini/mini.indentscope' }
require('mini.indentscope').setup()

vim.pack.add { gh 'nvim-mini/mini.move' }
require('mini.move').setup()

vim.pack.add { gh 'nvim-mini/mini.notify' }
require('mini.notify').setup()
-- == == == ==

-- Telescope
local telescope_plugins = {
	gh 'nvim-lua/plenary.nvim',
	gh 'nvim-telescope/telescope.nvim',
	gh 'nvim-telescope/telescope-ui-select.nvim',
	gh 'nvim-telescope/telescope-file-browser.nvim',
}
if vim.fn.executable 'make' == 1 then table.insert(telescope_plugins, gh 'nvim-telescope/telescope-fzf-native.nvim') end

vim.pack.add(telescope_plugins)

require('telescope').setup { extensions = { ['ui-select'] = { require('telescope.themes').get_dropdown() } } }
pcall(require('telescope').load_extension, 'fzf')
pcall(require('telescope').load_extension, 'ui-select')
pcall(require('telescope').load_extension, 'file_browser')

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, {desc='Find Files'})
vim.keymap.set('n', '<leader>fg', builtin.live_grep, {desc='Find Grep'})
vim.keymap.set('n', '<leader>fh', builtin.help_tags, {desc='Find Help'})
vim.keymap.set('n', '<leader>ft', builtin.builtin, {desc='Find Telescope'})
vim.keymap.set('n', '<leader>fc', '<cmd>Telescope colorscheme enable_preview=true<cr>', {desc='Find Colorschemes'})
vim.keymap.set('n', '<leader>fn', function() builtin.find_files {cwd = vim.fn.stdpath 'config', follow = true } end, {desc='Find Files in Config'})
vim.keymap.set('n', '<leader>fe', '<cmd>Telescope file_browser<cr>', {desc='Find File Explorer'})
vim.keymap.set('n', '<leader><leader>', builtin.buffers, {desc='Find Buffers'})
-- == == == ==

-- Tree Sitter
vim.pack.add { gh 'nvim-treesitter/nvim-treesitter', gh 'romus204/tree-sitter-manager.nvim' }
require('tree-sitter-manager').setup{ auto_install = true }

local function treesitter_try_attach(buf, language)
	if not vim.api.nvim_buf_is_valid(buf) then return end

	if not vim.treesitter.language.add(language) then return end

	vim.treesitter.start(buf, language)

	local has_indent_query = vim.treesitter.query.get(language, 'indents') ~= nil

	if has_indent_query then vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" end
end


local available_parsers = require('nvim-treesitter').get_available()
vim.api.nvim_create_autocmd('FileType', {
	callback = function(args)
		local buf, filetype = args.buf, args.match

		local language = vim.treesitter.language.get_lang(filetype)
		if not language then return end

		local installed_parsers = require('nvim-treesitter').get_installed 'parsers'

		if vim.tbl_contains(installed_parsers, language) then
			treesitter_try_attach(buf, language)
		elseif vim.tbl_contains(available_parsers, language) then
			require('nvim-treesitter').install(language):await(function() treesitter_try_attach(buf, language) end)
		else
			treesitter_try_attach(buf, language)
		end
	end,
})
-- == == == ==
