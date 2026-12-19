return {
	{
		"milanglacier/minuet-ai.nvim",
		config = function()
			require("minuet").setup({
				provider = "openai_fim_compatible",

				n_completions = 1,
				context_window = 512,

				request_timeout = 3,
				throttle = 1000,
				debounce = 400,

				provider_options = {
					openai_fim_compatible = {
						api_key = "TERM",
						name = "Ollama",
						end_point = "http://localhost:11434/v1/completions",
						model = "qwen2.5-coder:7b",

						optional = {
							max_tokens = 128,
							top_p = 0.9,
						},
					},
				},

				virtualtext = {
					auto_trigger_ft = { "*" },

					keymap = {
						accept = "<A-y>",
						accept_line = "<A-S-y>",
						accept_word = "<A-w>",
						next = "<A-n>",
						prev = "<A-p>",
						dismiss = "<A-e>",
					},
				},
			})
		end,
	},
}
