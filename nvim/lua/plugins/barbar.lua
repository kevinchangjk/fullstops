return {
	{
		"romgrk/barbar.nvim",
		dependencies = { "lewis6991/gitsigns.nvim", "nvim-tree/nvim-web-devicons" },
		config = function()
			vim.g.barbar_auto_setup = false
			require("barbar").setup({ clickable = false, exclude_ft = {}, exclude_name = {}, filetype = { custom_colors = false, enabled = true } })
			local map = vim.api.nvim_set_keymap
			local opts = { noremap = true, silent = true }
			map("n", "˙", "<Cmd>BufferPrevious<CR>", opts)
			map("n", "¬", "<Cmd>BufferNext<CR>", opts)
			map("n", "∆", "<Cmd>BufferMovePrevious<CR>", opts)
			map("n", "˚", "<Cmd>BufferMoveNext<CR>", opts)
			map("n", "¡", "<Cmd>BufferGoto 1<CR>", opts)
			map("n", "™", "<Cmd>BufferGoto 2<CR>", opts)
			map("n", "£", "<Cmd>BufferGoto 3<CR>", opts)
			map("n", "¢", "<Cmd>BufferGoto 4<CR>", opts)
			map("n", "∞", "<Cmd>BufferGoto 5<CR>", opts)
			map("n", "§", "<Cmd>BufferGoto 6<CR>", opts)
			map("n", "¶", "<Cmd>BufferGoto 7<CR>", opts)
			map("n", "•", "<Cmd>BufferGoto 8<CR>", opts)
			map("n", "ª", "<Cmd>BufferGoto 9<CR>", opts)
			map("n", "º", "<Cmd>BufferLast<CR>", opts)
			map("n", "π", "<Cmd>BufferPin<CR>", opts)
			map("n", "ç", "<Cmd>BufferClose<CR>", opts)
			map("n", "å", "<Cmd>BufferCloseAllButPinned<CR>", opts)
			map("n", "ø", "<Cmd>BufferPick<CR>", opts)
			map("n", "<Space>bb", "<Cmd>BufferOrderByBufferNumber<CR>", opts)
			map("n", "<Space>bd", "<Cmd>BufferOrderByDirectory<CR>", opts)
			map("n", "<Space>bl", "<Cmd>BufferOrderByLanguage<CR>", opts)
			map("n", "<Space>bw", "<Cmd>BufferOrderByWindowNumber<CR>", opts)
		end,
	},
}
