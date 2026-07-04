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
				-- Agentic Chat Adapter for Gemini: Primary adapter for chat/agentic workflows.
				acp = {
					gemini_cli = function()
						return require("codecompanion.adapters").extend("gemini_cli", {
							defaults = {
								auth_method = "gemini-api-key",
								timeout = 20000,
							},
							env = {
								GEMINI_API_KEY = os.getenv("GEMINI_API_KEY"),
							},
						})
					end,
				},
				-- HTTP adapter for Gemini: Use mainly for inline/cmd/background functionality.
				http = {
					gemini = function()
						return require("codecompanion.adapters").extend("gemini", {
							env = {
								api_key = "GEMINI_API_KEY",
							},
							schema = {
								model = {
									default = "gemini-2.5-flash",
								},
								temperature = {
									default = 0.2,
								},
								thinkingLevel = {
									default = nil,
									optional = true,
									enabled = function()
										return false
									end,
								},
							},
						})
					end,
				},
			},
			interactions = {
				chat = {
					adapter = {
						name = "gemini_cli",
						model = "gemini-2.5-flash",
					},
				},
				inline = {
					adapter = {
						name = "gemini",
						model = "gemini-2.5-flash",
					},
				},
				cmd = {
					adapter = {
						name = "gemini",
						model = "gemini-2.5-flash",
					},
				},
				background = {
					adapter = {
						name = "gemini",
						model = "gemini-2.5-flash-lite",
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
			{ "<leader>ci", "<cmd>CodeCompanion<cr>", mode = { "n", "v" }, desc = "AI Inline Prompt" },
			{ "<leader>ca", "<cmd>CodeCompanionChat Add<cr>", mode = "v", desc = "AI Add Selection" },
		},
	},
}
