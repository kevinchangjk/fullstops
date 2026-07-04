return {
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
}
