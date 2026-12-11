-- $HOME/.config/nvim/lua/autocmd.lua

-- Highlight Copied Text
vim.api.nvim_create_autocmd('TextYankPost', {
	desc = 'Highlight when yanking (copying) text',
	group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
	callback = function() vim.hl.on_yank() end,
})
-- == == == ==

-- Build Plugins 
vim.api.nvim_create_autocmd('PackChanged', {
	callback = function(ev)
		local name = ev.data.spec.name
		local kind = ev.data.kind
		if kind ~= 'install' and kind ~= 'update' then return end

		if name == 'telescope-fzf-native.nvim' and vim.fn.executable 'make' == 1 then
			run_build(name, { 'make' }, ev.data.path)
			return
		end

		if name == 'nvim-treesitter' then
			if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
			vim.cmd 'TSUpdate'
			return
		end
	end,
})
-- == == == ==

-- Autoformat + LSP Fallback
vim.api.nvim_create_autocmd('BufWritePre', {
	pattern = '*',
	callback = function()
		if next(vim.lsp.get_clients { bufnr = 0 }) ~= nil then
			vim.lsp.buf.format { async = false }
		else
			local pos = vim.api.nvim_win_get_cursor(0)
			vim.cmd 'normal! gg0=G'
			vim.api.nvim_win_set_cursor(0, pos)
		end
	end,
})
-- == == == ==
