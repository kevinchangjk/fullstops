require("luasnip.loaders.from_vscode").lazy_load()

-- nvim cmp config for autocompletion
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

-- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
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

-- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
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
