-- colour scheme
require("onedark").setup({
	style = "darker",

	colors = {
		bg4 = "#434852",
	},

	darker = {
		black = "#0e1013",
		bg0 = "#1f2329",
		bg1 = "#282c34",
		bg2 = "#30363f",
		bg3 = "#323641",
		bg_d = "#181b20",
		bg_blue = "#61afef",
		bg_yellow = "#e8c88c",
		fg = "#a0a8b7",
		purple = "#bf68d9",
		green = "#8ebd6b",
		orange = "#cc9057",
		blue = "#4fa6ed",
		yellow = "#e2b86b",
		cyan = "#48b0bd",
		red = "#e55561",
		grey = "#535965",
		light_grey = "#7a818e",
		dark_cyan = "#266269",
		dark_red = "#8b3434",
		dark_yellow = "#835d1a",
		dark_purple = "#7e3992",
		diff_add = "#272e23",
		diff_delete = "#2d2223",
		diff_change = "#172a3a",
		diff_text = "#274964",
	},

	-- Overwrites color
	highlights = {
		-- Visual / message area
		["Visual"] = { bg = "$bg4" },
		["MsgArea"] = { fg = "$fg", bg = "$black" },
		["MsgSeparator"] = { fg = "$bg4", bg = "$black" },

		-- Number column / gutter
		["LineNr"] = { fg = "$grey", bg = "$bg_d" },
		["LineNrAbove"] = { fg = "$grey", bg = "$bg_d" },
		["LineNrBelow"] = { fg = "$grey", bg = "$bg_d" },
		["CursorLineNr"] = { fg = "$yellow", bg = "$bg2", fmt = "bold" },

		-- Sign / fold columns beside line numbers
		["SignColumn"] = { bg = "$bg_d" },
		["FoldColumn"] = { fg = "$grey", bg = "$bg_d" },

		-- Active cursor line
		["CursorLine"] = { bg = "$bg_d" },

		-- cmp menus
		["CmpCmdlineMenu"] = { fg = "$fg", bg = "$bg4" },
		["CmpCmdlineSel"] = { fg = "$fg", bg = "$grey", fmt = "bold" },
		["CmpCmdlineBorder"] = { fg = "$grey", bg = "$bg4" },

		-- Existing float/telescope overrides
		["FloatBorder"] = { bg = "$bg3" },
		["NormalFloat"] = { bg = "$bg3" },
		["ColorColumn"] = { bg = "$bg2" },
		["Folded"] = { bg = "$bg2" },

		["TelescopePromptNormal"] = { bg = "$bg2" },
		["TelescopePromptTitle"] = { bg = "$bg2" },
		["TelescopePromptBorder"] = { bg = "$bg2" },
		["TelescopePreviewNormal"] = { bg = "$bg2" },
		["TelescopePreviewTitle"] = { bg = "$bg2" },
		["TelescopePreviewBorder"] = { bg = "$bg2" },
		["TelescopeResultsNormal"] = { bg = "$bg2" },
		["TelescopeResultsTitle"] = { bg = "$bg2" },
		["TelescopeResultsBorder"] = { bg = "$bg2" },
		["TelescopeSelection"] = { bg = "$grey" },
		["TelescopeSelectionCaret"] = { bg = "$grey" },
		["TelescopePreviewLine"] = { bg = "$grey" },

		["BufferTabpageFill"] = { bg = "$black" },
		["TabLine"] = { bg = "$black" },
	},

	-- Makes background not transparent
	transparent = false,
	term_colors = true,
})

vim.opt.colorcolumn = "80"

require("onedark").load()
