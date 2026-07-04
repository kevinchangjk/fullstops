return {
	{
		"nguyenvukhang/nvim-toggler",
		keys = { { "<leader>i", "<cmd>Toggler<cr>", desc = "Toggle word" } },
		config = function()
			require("nvim-toggler").setup({
				["1"] = "0",
				["true"] = "false",
				["True"] = "False",
				["=="] = "!=",
				["==="] = "!==",
				["&&"] = "||",
				["frontend"] = "backend",
				["male"] = "female",
				["and"] = "or",
				["nvim"] = "emacs",
			})
		end,
	},
}
