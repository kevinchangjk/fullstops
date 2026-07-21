return {
	{
		"olimorris/codecompanion.nvim",
		version = "^19.0.0",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-treesitter/nvim-treesitter",
		},
		acp = {
			opencode = function()
				return require("codecompanion.adapters").extend("opencode", {
					defaults = {
						session_config_options = {
							model = "openai/gpt-5.6-terra",
						},
					},
				})
			end,
		},
		opts = {
			interactions = {
				-- Agentic chat through OpenCode.
				chat = {
					adapter = {
						name = "opencode",
						model = "openai/gpt-5.6-terra",
					},
				},

				-- Inline edits directly through OpenAI Responses API.
				inline = {
					adapter = {
						name = "openai_responses",
						model = "gpt-5.6-terra",
					},
				},

				-- Background tasks directly through OpenAI Responses API.
				background = {
					adapter = {
						name = "openai_responses",
						model = "gpt-5.6-terra",
					},
				},

				-- Command generation directly through OpenAI Responses API.
				cmd = {
					adapter = {
						name = "openai_responses",
						model = "gpt-5.6-terra",
					},
				},
			},
			opts = {
				log_level = "ERROR",
			},
		},
		keys = {
			{ "<leader>cx", "<cmd>CodeCompanionActions<cr>", mode = { "n", "v" }, desc = "AI Actions" },
			{
				"<leader>cc",
				"<cmd>CodeCompanionChat Toggle<cr>",
				mode = { "n", "v" },
				desc = "AI Chat",
			},
			{ "<leader>ca", "<cmd>CodeCompanionChat Add<cr>", mode = "v", desc = "AI Add Selection" },
		},
	},
}
