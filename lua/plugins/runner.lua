--[[
    Code Running
]]

local commands = {
	c = { "gcc -o a.out ", " && ./a.out && rm a.out" },
	cpp = { "g++ -o a.out ", " && ./a.out && rm a.out" },
	python = { "python3 ", "" },
	javascript = { "node ", "" },
	typescript = { "node ", "" },
	java = { "java ", "" },
	sh = { "bash ", "" },
}

local function do_command()
	local file_type = vim.bo.filetype
	local filename = vim.fn.expand("%:t")

	local command_config = commands[file_type]

	if command_config ~= nil then
		local command = command_config[1] .. filename .. command_config[2]
		vim.cmd("!" .. command)
	else
		vim.notify("No command configured for: " .. file_type, vim.log.levels.WARN)
	end
end

vim.keymap.set("n", "<F5>", do_command, {
	desc = "Quick Code Run",
})
