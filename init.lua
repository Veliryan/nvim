-- $HOME/.config/nvim/init.lua

--[[
--	This config was heavily inspired by gh nvim-lua/kickstart.nvim
--]]

-- Performance
vim.loader.enable()
-- == == == ==

-- Prerequisits
vim.g.mapleader = " "
require("functions")
-- == == == ==

-- Colorschemes
vim.pack.add({ gh("folke/tokyonight.nvim"), gh("catppuccin/nvim"), gh("rebelot/kanagawa.nvim"), gh("rose-pine/neovim") })
vim.cmd([[colorscheme rose-pine-moon]])
-- == == == ==

-- Load Configuration Files
require("autocmd")
require("settings")
require("keybinds")

require("general-plugins")

require("lsp-config")
require("completion")
-- == == == ==
