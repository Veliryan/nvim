-- $HOME/.config/nvim/init.lua
vim.loader.enable()
vim.g.mapleader = " "

-- functions and autocmds must be loaded first 
require("functions-and-autocmds")

-- packages should be loaded second
require("load-packages")


-- everything else can be loaded now ...
require("visuals")
require("settings")
require("universal-keymaps")
require("splits-and-tabs")
require("file-movement")
require("surround")
require("lsp")
require("diysnippets")
require("documentations")
