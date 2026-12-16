-- $HOME/.config/nvim/lua/functions-and-autocmds.lua

-- Highlight yanking
vim.api.nvim_create_autocmd('TextYankPost', {
	desc = 'Highlight when yanking (copying) text',
	group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
	callback = function() vim.hl.on_yank() end,
})

-- Github abbreviation
function gh(repo) return 'https://github.com/' .. repo end

-- Building
-- -- from 'nvim-lua/kickstart.nvim'
local function run_build(name, cmd, cwd)
	local result = vim.system(cmd, { cwd = cwd }):wait()
	if result.code ~= 0 then
		local stderr = result.stderr or ''
		local stdout = result.stdout or ''
		local output = stderr ~= '' and stderr or stdout
		if output == '' then output = 'No output from build command.' end
		vim.notify(('Build failed for %s:\n%s'):format(name, output), vim.log.levels.ERROR)
	end
end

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

-- Get Project root
function get_project_root()
    local markers = { ".git" } -- markers for the project root

    local path = vim.api.nvim_buf_get_name(0)
    local current_dir = vim.fn.fnamemodify(path, ":h")

    local root = vim.fs.root(current_dir, markers)

    return root or current_dir
end
