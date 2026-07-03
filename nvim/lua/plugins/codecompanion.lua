return {
	{
		"olimorris/codecompanion.nvim",
		version = "^19.0.0",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-treesitter/nvim-treesitter",
		},
		opts = {
			adapters = {
				http = {
					ollama = function()
						return require("codecompanion.adapters").extend("ollama", {
							schema = {
								model = {
									default = "qwen2.5-coder:7b",
								},
								temperature = {
									default = 0.2,
								},
							},
						})
					end,
				},
			},
			interactions = {
				chat = {
					adapter = {
						name = "ollama",
						model = "qwen2.5-coder:7b",
					},
				},
				inline = {
					adapter = {
						name = "ollama",
						model = "qwen2.5-coder:7b",
					},
				},
				cmd = {
					adapter = {
						name = "ollama",
						model = "qwen2.5-coder:7b",
					},
				},
				background = {
					adapter = {
						name = "ollama",
						model = "qwen2.5-coder:7b",
					},
				},
			},
			opts = {
				log_level = "ERROR",
			},
		},
		keys = {
			{ "<leader>cx", "<cmd>CodeCompanionActions<cr>", mode = { "n", "v" }, desc = "AI Actions" },
			{ "<leader>cc", "<cmd>CodeCompanionChat Toggle<cr>", mode = { "n", "v" }, desc = "AI Chat" },
			{ "<leader>ci", "<cmd>CodeCompanion<cr>", mode = { "n", "v" }, desc = "AI Edit" },
			{ "<leader>ca", "<cmd>CodeCompanionChat Add<cr>", mode = "v", desc = "AI Add Selection" },
		},
	},
}
