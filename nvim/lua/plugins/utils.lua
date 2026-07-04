-- useful utility for the editor itself
return {
	{
		"mbbill/undotree",
		keys = {
			{ "<leader>t", "<cmd>UndotreeToggle<cr>", desc = "Toggle Undotree" },
		},
	},
	{
		"nvim-tree/nvim-tree.lua",
		dependencies = {
			"nvim-tree/nvim-web-devicons", -- OPTIONAL: for file icons
		},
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
		"ThePrimeagen/harpoon",
		keys = {
			{
				"<leader>h",
				function()
					require("harpoon.ui").toggle_quick_menu()
				end,
				desc = "Harpoon menu",
			},
			{
				"<leader>mk",
				function()
					require("harpoon.mark").add_file()
					require("harpoon.ui").toggle_quick_menu()
				end,
				desc = "Harpoon add file",
			},
			{
				"<leader>1",
				function()
					require("harpoon.ui").nav_file(1)
				end,
				desc = "Harpoon file 1",
			},
			{
				"<leader>2",
				function()
					require("harpoon.ui").nav_file(2)
				end,
				desc = "Harpoon file 2",
			},
			{
				"<leader>3",
				function()
					require("harpoon.ui").nav_file(3)
				end,
				desc = "Harpoon file 3",
			},
			{
				"<leader>4",
				function()
					require("harpoon.ui").nav_file(4)
				end,
				desc = "Harpoon file 4",
			},
			{
				"<leader>5",
				function()
					require("harpoon.ui").nav_file(5)
				end,
				desc = "Harpoon file 5",
			},
			{
				"<leader>6",
				function()
					require("harpoon.ui").nav_file(6)
				end,
				desc = "Harpoon file 6",
			},
			{
				"<leader>7",
				function()
					require("harpoon.ui").nav_file(7)
				end,
				desc = "Harpoon file 7",
			},
			{
				"<leader>8",
				function()
					require("harpoon.ui").nav_file(8)
				end,
				desc = "Harpoon file 8",
			},
			{
				"<leader>9",
				function()
					require("harpoon.ui").nav_file(9)
				end,
				desc = "Harpoon file 9",
			},
		},
	},
	{
		"romgrk/barbar.nvim",
		dependencies = {
			"lewis6991/gitsigns.nvim", -- OPTIONAL: for git status
			"nvim-tree/nvim-web-devicons", -- OPTIONAL: for file icons
		},
		config = function()
			vim.g.barbar_auto_setup = false
			require("barbar").setup({
				-- Enables/disable clickable tabs
				--  - left-click: go to buffer
				--  - middle-click: delete buffer
				clickable = false,

				-- Excludes buffers from the tabline
				exclude_ft = {},
				exclude_name = {},
				filetype = {
					-- Sets the icon's highlight group.
					-- If false, will use nvim-web-devicons colors
					custom_colors = false,

					-- Requires `nvim-web-devicons` if `true`
					enabled = true,
				},
			})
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

	-- smooth scrolling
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
		"nvim-treesitter/nvim-treesitter",
		config = function()
			local treesitter = require("nvim-treesitter")

			treesitter.setup({
				install_dir = vim.fn.stdpath("data") .. "/site",
			})

			local parsers = {
				"bash",
				"c",
				"cpp",
				"css",
				"dockerfile",
				"go",
				"html",
				"java",
				"javascript",
				"json",
				"latex",
				"lua",
				"make",
				"markdown",
				"markdown_inline",
				"proto",
				"python",
				"rust",
				"typescript",
				"solidity",
				"sql",
				"vim",
				"vimdoc",
				"yaml",
			}

			treesitter.install(parsers)

			local filetypes = {
				"bash",
				"sh",
				"zsh",
				"c",
				"cpp",
				"css",
				"dockerfile",
				"go",
				"html",
				"java",
				"javascript",
				"json",
				"tex",
				"lua",
				"make",
				"markdown",
				"proto",
				"python",
				"rust",
				"typescript",
				"typescriptreact",
				"javascriptreact",
				"solidity",
				"sql",
				"vim",
				"help",
				"yaml",
			}

			vim.api.nvim_create_autocmd("FileType", {
				pattern = filetypes,
				callback = function(args)
					local bufnr = args.buf
					pcall(vim.treesitter.start, bufnr)
					pcall(function()
						vim.bo[bufnr].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end)
				end,
			})
		end,
	},

	-- syntax highlighting
	"nvim-treesitter/nvim-treesitter-context",
}
