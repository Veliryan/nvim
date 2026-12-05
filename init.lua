vim.loader.enable()

--[[
--	Basic Configuration
--]]
require("configuration.settings")
require("configuration.keymaps")
require("configuration.vimpack")

--[[
--	Plugin Configuration
--]]
require("plugins.quality-of-life")
require("plugins.telescope")
require("plugins.snippets")
require("plugins.treesitter")
require("plugins.runner")

--[[
--	LSP Configuration
--]]
require("lsp.status")
require("lsp.lsp-config")
require("lsp.formatting")
