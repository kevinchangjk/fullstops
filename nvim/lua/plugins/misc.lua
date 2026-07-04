-- Miscellaneous plugins
return {

	-- markdown preview
	{
		"iamcco/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		build = "cd app && yarn install",
		keys = {
			{ "<leader>md", "<cmd>MarkdownPreviewToggle<cr>", desc = "Toggle Markdown preview" },
		},
		init = function()
			vim.g.mkdp_filetypes = { "markdown" }
		end,
		ft = { "markdown" },
	},

	-- uml
	{
		"weirongxu/plantuml-previewer.vim",
		keys = {
			{ "<leader>mlp", "<cmd>PlantumlToggle<cr>", desc = "Toggle PlantUML preview" },
		},
		init = function()
			vim.api.nvim_create_autocmd("FileType", {
				pattern = "plantuml",
				callback = function()
					vim.cmd(
						[[let g:plantuml_previewer#plantuml_jar_path = get(matchlist(system('cat `which plantuml` | grep plantuml.jar'), '\v.*\s[''\"]?(\S+plantuml\.jar).*'), 1, 0)]]
					)
				end,
			})
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-context",
		config = function()
			require("treesitter-context").setup({
				enable = true,
				max_lines = 0,
				trim_scope = "outer",
				patterns = {
					default = { "class", "function", "method", "for", "while", "if", "switch", "case" },
					tex = { "chapter", "section", "subsection", "subsubsection" },
					rust = { "impl_item", "struct", "enum" },
					scala = { "object_definition" },
					vhdl = { "process_statement", "architecture_body", "entity_declaration" },
					markdown = { "section" },
					elixir = { "anonymous_function", "arguments", "block", "do_block", "list", "map", "tuple", "quoted_content" },
				},
				exact_patterns = {},
				zindex = 20,
				mode = "cursor",
				separator = nil,
			})
		end,
	},

	-- git
	{ "tpope/vim-fugitive", dependencies = {
		"tyru/open-browser.vim",
		"aklt/plantuml-syntax",
	} },

	-- wakatime: coding tracker and analytics
	"wakatime/vim-wakatime",

	-- inverter
	{
		"nguyenvukhang/nvim-toggler",
		keys = {
			{ "<leader>i", "<cmd>Toggler<cr>", desc = "Toggle word" },
		},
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
