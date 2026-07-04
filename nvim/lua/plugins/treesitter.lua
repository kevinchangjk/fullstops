return {
	{
		"nvim-treesitter/nvim-treesitter",
		config = function()
			local treesitter = require("nvim-treesitter")
			treesitter.setup({ install_dir = vim.fn.stdpath("data") .. "/site" })
			treesitter.install({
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
			})
			vim.api.nvim_create_autocmd("FileType", {
				pattern = {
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
				},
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
}
