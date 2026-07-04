return {
	{
		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		event = "InsertEnter",

		opts = {
			panel = {
				enabled = false,
			},

			suggestion = {
				enabled = true,
				auto_trigger = true,
				hide_during_completion = true,
				debounce = 75,
				trigger_on_accept = true,

				keymap = {
					accept = "<C-y>",
					accept_word = "<C-w>",
					accept_line = "<C-l>",
					prev = "<C-p>",
					dismiss = "<C-c>",
				},
			},

			filetypes = {
				markdown = true,
				gitcommit = true,
				gitrebase = false,
				help = false,
				yaml = true,
				["*"] = true,
			},
		},
	},
	{
		"AndreM222/copilot-lualine",
		dependencies = { "zbirenbaum/copilot.lua" },
	},
}
