vim.keymap.set("n", "<leader>sh", ":tabnew | e " .. vim.fn.stdpath("config") .. "/lua/diysnippets.lua<cr>")
		
local snippets = {
	lua = {
		["<key"] = [[
vim.keymap.set("${1:mode}", "${2:trigger}", "${3:action}")
		]]
	},
	sh = {
		["<command"] = [[
if command -v ${1:command} >/dev/null 2>&1; then
	${2:code}
fi
		]]
	},
	python = {
		["<def"] = [[
def ${1:name}(${2:arguements}):
	${3:code}
		]],
		["<foreach"] = [[
for ${1:variable} in ${2:list}:
	${3:code}
		]],
		["<forrange"] = [[
for ${1:variable} in range(${2:from},${3:to}):
	${4:code}
		]],
	},
	typescript = {
		["<func"] = [[
function ${1:name}(${2:variable}: ${3:type}) {
	${4:code}
}
		]],
	},
	java = {
		["<class"] = [[
public class ${1:name} {
	${2:code}
}
		]],
		["<main"] = [[
public static void main(String[] args) {
	${1:code}
}
		]],
		["<print"] = [[
System.out.log("${1:blablabla}")$2;
		]]
	}
}

local group = vim.api.nvim_create_augroup("UserSnippets", {
    clear = true,
})

vim.api.nvim_create_autocmd("FileType", {
    group = group,

    callback = function(ev)
        local ft = vim.bo[ev.buf].filetype
        local ft_snippets = snippets[ft] or {}

        for trigger, body in pairs(ft_snippets) do
            vim.keymap.set("i", trigger, function()
                vim.snippet.expand(body)
            end, {
                buffer = ev.buf,
                desc = "Expand " .. ft .. " snippet",
            })
        end
    end,
})
