-- $HOME/.config/nvim/lua/lsp.lua

--[[
--	There is no autoinstall for the lsp servers.
--	Simple comment those you don't have or don't want to use under 'lsp configs'
--    and uncomment those that you wish to use...
--]]

-- easy check
vim.keymap.set("n", "<leader>ll", ":tabnew | Ex " .. vim.fn.stdpath("log") .. "<cr>")
vim.keymap.set("n", "<leader>lc", ":tabnew | checkhealth vim.lsp<cr>")

-- completion
vim.o.complete = ".,w,b,o"
vim.o.completeopt = "menuone,noselect,fuzzy"
vim.o.autocomplete = true
vim.o.autocompletedelay = 250

vim.keymap.set("i", "<c-j>", "<c-n>")
vim.keymap.set("i", "<c-k>", "<c-p>")
vim.keymap.set("i", "<c-l>", "<c-y>")

-- lsp configs (uncomment those which you whish to use)
-- require("lspconfigs.clangd") -- C / C++
-- require("lspconfigs.lua") -- Lua
-- require("lspconfigs.sh") -- sh / bash / zsh / fish
-- require("lspconfigs.ts") -- Javascript / Typescript
-- require("lspconfigs.rs") -- rust
-- require("lspconfigs.zig") -- zig
