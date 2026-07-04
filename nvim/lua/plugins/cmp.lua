-- autocompletion
return {
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-cmdline",
			"L3MON4D3/LuaSnip",
			"saadparwaiz1/cmp_luasnip",
			"rafamadriz/friendly-snippets",
		},
		config = function()
			require("luasnip.loaders.from_vscode").lazy_load()

			vim.opt.completeopt = { "menu", "menuone", "noselect" }
			local cmp = require("cmp")
			local luasnip = require("luasnip")

			local select_opts = { behavior = cmp.SelectBehavior.Select }

			cmp.setup({
				snippet = {
					expand = function(args)
						luasnip.lsp_expand(args.body)
					end,
				},
				sources = cmp.config.sources({
					{ name = "path" },
					{ name = "nvim_lsp", keyword_length = 3 },
					{ name = "luasnip", keyword_length = 2 },
					{ name = "buffer", keyword_length = 3 },
				}),
				window = {
					completion = {
						border = "none",
						winhighlight = "Normal:CmpCmdlineMenu,FloatBorder:CmpCmdlineBorder,CursorLine:CmpCmdlineSel,Search:None",
					},
					documentation = {
						border = "rounded",
						winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder",
					},
				},
				formatting = {
					fields = { "menu", "abbr", "kind" },
				},
				mapping = {
					["<Tab>"] = cmp.mapping.confirm({ select = true }),
					["<C-n>"] = cmp.mapping(function(fallback)
						local col = vim.fn.col(".") - 1
						if cmp.visible() then
							cmp.select_next_item(select_opts)
						elseif col == 0 or vim.fn.getline("."):sub(col, col):match("%s") then
							fallback()
						else
							cmp.complete()
						end
					end, { "i", "s" }),
					["<C-p>"] = cmp.mapping(function(fallback)
						if cmp.visible() then
							cmp.select_prev_item(select_opts)
						else
							fallback()
						end
					end, { "i", "s" }),
					["<C-c>"] = cmp.mapping.abort(),
				},
			})

			cmp.setup.cmdline({ "/", "?" }, {
				mapping = cmp.mapping.preset.cmdline(),
				sources = {
					{ name = "buffer" },
				},
				window = {
					completion = {
						border = "none",
						winhighlight = table.concat({
							"Normal:CmpCmdlineMenu",
							"FloatBorder:CmpCmdlineBorder",
							"CursorLine:CmpCmdlineSel",
							"Search:None",
						}, ","),
					},
				},
			})

			cmp.setup.cmdline(":", {
				mapping = cmp.mapping.preset.cmdline(),
				sources = cmp.config.sources({
					{ name = "path" },
				}, {
					{ name = "cmdline" },
				}),
				window = {
					completion = {
						border = "none",
						winhighlight = table.concat({
							"Normal:CmpCmdlineMenu",
							"FloatBorder:CmpCmdlineBorder",
							"CursorLine:CmpCmdlineSel",
							"Search:None",
						}, ","),
					},
				},
			})
		end,
	},
}
