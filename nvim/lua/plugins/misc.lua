return {
	{
		"mbbill/undotree",
		keys = { { "<leader>t", "<cmd>UndotreeToggle<cr>", desc = "Toggle Undotree" } },
	},
	{
		"nvim-tree/nvim-tree.lua",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		keys = {
			{ "<leader>n", "<cmd>NvimTreeToggle<cr>", desc = "Toggle NvimTree" },
			{ "<leader>fn", "<cmd>NvimTreeFindFile<cr>", desc = "Find file in NvimTree" },
			{ "<leader>cn", "<cmd>NvimTreeCollapse<cr>", desc = "Collapse NvimTree" },
		},
		config = function()
			require("nvim-tree").setup()
		end,
	},
	{
		"psliwka/vim-smoothie",
		keys = {
			{ "<c-u>", "<Plug>(SmoothieUpwards)", mode = "n" },
			{ "<c-d>", "<Plug>(SmoothieDownwards)", mode = "n" },
		},
	},
	{
		"nvim-tree/nvim-web-devicons",
		config = function()
			require("nvim-web-devicons").setup({})
		end,
	},
	{
		"iamcco/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		build = "cd app && yarn install",
		keys = { { "<leader>md", "<cmd>MarkdownPreviewToggle<cr>", desc = "Toggle Markdown preview" } },
		init = function()
			vim.g.mkdp_filetypes = { "markdown" }
		end,
		ft = { "markdown" },
	},
	{ "tpope/vim-fugitive", dependencies = { "tyru/open-browser.vim", "aklt/plantuml-syntax" } },
	"wakatime/vim-wakatime",
}
