-- $HOME/.config/nvim/lua/documentations.lua
-- This file is not a documentation but a config for document files like .md

-- todo-comments
require("todo-comments").setup({
	signs = true,
	highlight = {
		multiline = false
	}
})
-- NOTE: 
-- FIX: 
-- HACK: 
-- WARN: 
-- PERF: 
-- TEST: 
-- TODO:


-- render-markdown
require("render-markdown").setup()
