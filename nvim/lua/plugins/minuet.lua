return {
	{
		"milanglacier/minuet-ai.nvim",
		event = "VeryLazy",
		config = function()
			require("minuet").setup({
				provider = "openai_fim_compatible",

				-- Conservative settings for M1 / 16 GB RAM.
				n_completions = 1,
				context_window = 1024,
				request_timeout = 3,
				throttle = 1200,
				debounce = 800,

				provider_options = {
					openai_fim_compatible = {
						api_key = "TERM",
						name = "Ollama",
						end_point = "http://localhost:11434/v1/completions",
						model = "qwen2.5-coder:3b",
						optional = {
							max_tokens = 56,
							top_p = 0.9,
						},
					},
				},

				virtualtext = {
					auto_trigger_ft = {
						"lua",
						"rust",
						"go",
						"python",
						"typescript",
						"javascript",
						"solidity",
						"java",
						"json",
						"markdown",
						"c",
						"cpp",
					},
					keymap = {
						accept = "<C-y>",
						accept_line = "<C-l>",
						accept_n_lines = "<C-p>",
						prev = "<C-a>",
						next = "<C-s>",
						dismiss = "<C-n>",
					},
				},
			})
		end,
	},
}
