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
							model = "openai/gpt-5.4-mini",
						},
					},
				})
			end,
		},
		opts = {
			interactions = {
				chat = {
					adapter = {
						name = "opencode",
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
