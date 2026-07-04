return {
	{
		"weirongxu/plantuml-previewer.vim",
		keys = { { "<leader>mlp", "<cmd>PlantumlToggle<cr>", desc = "Toggle PlantUML preview" } },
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
}
