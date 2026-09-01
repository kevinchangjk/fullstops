-- mason: lsp
return {
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = {
			"williamboman/mason.nvim",
		},
		config = function()
			require("mason-lspconfig").setup({
				-- We manually enable servers below with vim.lsp.enable().
				-- This avoids mason-lspconfig auto-enabling servers before your custom config is applied.
				automatic_enable = false,
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
		},
		config = function()
			local baseconfig = require("core.lspconfig")

			vim.lsp.config(
				"lua_ls",
				baseconfig({
					settings = {
						Lua = {
							runtime = { version = "LuaJIT" },
							diagnostics = { globals = { "vim", "use" } },
							workspace = { library = vim.api.nvim_get_runtime_file("", true) },
							telemetry = { enable = false },
						},
					},
				})
			)

			vim.lsp.config("bashls", baseconfig())
			vim.lsp.config("jsonls", baseconfig())
			vim.lsp.config("marksman", baseconfig())
			vim.lsp.config(
				"pylsp",
				baseconfig({
					settings = {
						pylsp = {
							plugins = { pycodestyle = { ignore = { "W292", "W293", "W391" }, maxLineLength = 100 } },
						},
					},
				})
			)
			vim.lsp.config(
				"rust_analyzer",
				baseconfig({
					settings = {
						["rust-analyzer"] = {
							cargo = { allFeatures = true },
							checkOnSave = { enable = false },
							diagnostics = { enable = false },
						},
					},
				})
			)
			vim.lsp.config("jdtls", baseconfig())
			vim.lsp.config("ts_ls", baseconfig())
			vim.lsp.config("clangd", baseconfig())
			vim.lsp.config(
				"sqlls",
				baseconfig({
					cmd = { "sql-language-server", "up" },
					filetypes = { "sql", "mysql" },
				})
			)
			vim.lsp.config("gopls", baseconfig())

			vim.lsp.enable({
				"lua_ls",
				"bashls",
				"jsonls",
				"marksman",
				"pylsp",
				"rust_analyzer",
				"jdtls",
				"ts_ls",
				"clangd",
				"sqlls",
				"gopls",
			})
		end,
	},
	{
		"mfussenegger/nvim-lint",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			local lint = require("lint")
			local function get_cur_file_extension(bufnr)
				bufnr = bufnr or 0
				local filename = vim.api.nvim_buf_get_name(bufnr)
				local ext = vim.fn.fnamemodify(filename, ":e")
				if ext == "" then
					local ft = vim.bo[bufnr].filetype
					if ft == "markdown" then
						return ".md"
					elseif ft == "text" then
						return ".txt"
					elseif ft == "tex" or ft == "latex" then
						return ".tex"
					end
				end
				return "." .. ext
			end
			lint.linters_by_ft = {
				text = { "vale" },
				markdown = { "vale" },
				tex = { "vale" },
				latex = { "vale" },
				javascript = { "eslint_d" },
				typescript = { "eslint_d" },
				lua = { "selene" },
				html = { "markuplint" },
				json = { "jsonlint" },
				java = { "checkstyle" },
				css = { "stylelint" },
				scss = { "stylelint" },
				c = { "cpplint" },
				cpp = { "cpplint" },
				python = { "pylint" },
				rust = { "clippy" },
				sql = { "sqlfluff" },
				go = { "golangcilint" },
			}
			lint.linters.vale.args = {
				"--no-exit",
				"--config",
				vim.fn.expand("~/.config/nvim/configs/vale/.vale.ini"),
				"--output",
				"JSON",
				"--ext",
				get_cur_file_extension,
			}
			lint.linters.clippy.ignore_exitcode = true -- stops clippy from returning exit codes when code doesn't compile
			vim.keymap.set("n", "<leader>e", function()
				vim.diagnostic.open_float(nil, { focus = false })
			end, { desc = "Show diagnostic" })
			vim.keymap.set("n", "<leader>,", function()
				vim.diagnostic.jump({ count = -1, float = true })
			end, { desc = "Previous diagnostic" })
			vim.keymap.set("n", "<leader>.", function()
				vim.diagnostic.jump({ count = 1, float = true })
			end, { desc = "Next diagnostic" })
			vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Diagnostics list" })
			vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
				callback = function()
					lint.try_lint()
				end,
			})
		end,
	},
}
