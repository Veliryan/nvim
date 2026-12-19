-- config/settings.lua
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.scrolloff = 5

vim.o.tabstop = 4
vim.o.shiftwidth = 0 -- if 0 then takes the tabstop value

vim.wrap = true
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.o.breakindent = true
vim.o.showbreak = "d>"
vim.o.showmatch = true

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.cmdheight = 0

vim.o.mouse = "a"
vim.o.showmode = false
vim.o.undofile = true
vim.o.signcolumn = "yes"
vim.o.confirm = true

vim.cmd("colorscheme cyberdream")
