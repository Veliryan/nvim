--[[
--	LuaSnip
--]]
vim.pack.add({ "https://github.com/L3MON4D3/LuaSnip" })
local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

vim.keymap.set({ "i" }, "<M-P>", function()
	ls.expand()
end, { silent = true })
vim.keymap.set({ "i", "s" }, "<M-L>", function()
	ls.jump(1)
end, { silent = true })
vim.keymap.set({ "i", "s" }, "<M-H>", function()
	ls.jump(-1)
end, { silent = true })

vim.keymap.set({ "i", "s" }, "<M-E>", function()
	if ls.choice_active() then
		ls.change_choice(1)
	end
end, { silent = true })

ls.add_snippets("lua", {
	s("pack", {
		t({ "vim.pack.add {", "	" }),
		i(1),
		t({ "", "}" }),
	}),
	s("github", {
		t('"https://github.com/'),
		i(1),
		t("/"),
		i(2),
		t('",'),
	}),
})
