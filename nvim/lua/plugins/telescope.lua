-- Telescope & dependencies
return {
	{
		"nvim-telescope/telescope.nvim",
		lazy = false,
		priority = 100,
		dependencies = {
			"nvim-telescope/telescope-fzy-native.nvim",
			"nvim-lua/plenary.nvim",
			"BurntSushi/ripgrep",
		},
		config = function()
			local nnoremap = Map.noremap("n")
			nnoremap("<leader>ff", "<cmd>Telescope find_files<cr>")
			nnoremap("<leader>fg", "<cmd>Telescope live_grep<cr>")
			nnoremap("<leader>fb", "<cmd>Telescope buffers<cr>")
			nnoremap("<leader>fh", "<cmd>Telescope help_tags<cr>")
		end,
	},
}
