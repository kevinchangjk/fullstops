return {
	{
		"jay-babu/mason-nvim-dap.nvim",
		dependencies = {
			"williamboman/mason.nvim",
			"mfussenegger/nvim-dap",
		},
		config = function()
			require("mason-nvim-dap").setup({
				automatic_installation = true,
				ensure_installed = {
					"bash",
					"cppdbg",
					"python",
					"delve",
					"java",
					"pwa-node",
					"pwa-chrome",
				},
			})
		end,
	},
	{
		"mfussenegger/nvim-dap",
		dependencies = { "rcarriga/nvim-dap-ui", "nvim-neotest/nvim-nio" },
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")
			local mason_registry = require("mason-registry")

			dapui.setup()

			local function mason_bin(name)
				return mason_registry.get_package(name):get_install_path() .. "/" .. name
			end

			dap.adapters.bashdb = {
				type = "executable",
				command = mason_bin("bash-debug-adapter"),
			}

			dap.adapters.cppdbg = {
				type = "executable",
				command = mason_registry.get_package("cpptools"):get_install_path()
					.. "/extension/debugAdapters/bin/OpenDebugAD7",
			}

			dap.adapters.python = {
				type = "executable",
				command = mason_registry.get_package("debugpy"):get_install_path() .. "/venv/bin/python",
				args = { "-m", "debugpy.adapter" },
			}

			dap.adapters.delve = {
				type = "server",
				port = "${port}",
				executable = {
					command = mason_registry.get_package("delve"):get_install_path() .. "/dlv",
					args = { "dap", "-l", "127.0.0.1:${port}" },
				},
			}

			dap.adapters.java = {
				type = "executable",
				command = mason_registry.get_package("java-debug-adapter"):get_install_path() .. "/adapter.jar",
				args = {
					"-jar",
					mason_registry.get_package("java-debug-adapter"):get_install_path() .. "/adapter.jar",
				},
			}

			dap.adapters["pwa-node"] = {
				type = "server",
				host = "127.0.0.1",
				port = "${port}",
				executable = {
					command = mason_registry.get_package("js-debug-adapter"):get_install_path() .. "/js-debug-adapter",
					args = { "${port}" },
				},
			}

			dap.adapters["pwa-chrome"] = dap.adapters["pwa-node"]

			dap.configurations.bash = {
				{
					type = "bashdb",
					request = "launch",
					name = "Launch file",
					program = "${file}",
					cwd = "${workspaceFolder}",
					terminal = "integrated",
				},
			}

			dap.configurations.c = {
				{
					type = "cppdbg",
					request = "launch",
					name = "Launch file",
					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
					end,
					cwd = "${workspaceFolder}",
					stopAtEntry = true,
				},
			}
			dap.configurations.cpp = dap.configurations.c
			dap.configurations.rust = dap.configurations.c

			dap.configurations.python = {
				{
					type = "python",
					request = "launch",
					name = "Launch file",
					program = "${file}",
					console = "integratedTerminal",
					cwd = "${workspaceFolder}",
				},
			}

			dap.configurations.go = {
				{
					type = "delve",
					name = "Debug",
					request = "launch",
					program = "${file}",
				},
			}

			dap.configurations.java = {
				{
					type = "java",
					request = "launch",
					name = "Launch file",
					mainClass = function()
						return vim.fn.input("Main class: ")
					end,
				},
			}

			dap.configurations.javascript = {
				{
					type = "pwa-node",
					request = "launch",
					name = "Launch file",
					program = "${file}",
					cwd = "${workspaceFolder}",
				},
			}

			dap.configurations.typescript = dap.configurations.javascript
			dap.configurations.javascriptreact = dap.configurations.javascript
			dap.configurations.typescriptreact = dap.configurations.javascript

			vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "DAP continue" })
			vim.keymap.set("n", "<leader>dso", dap.step_over, { desc = "DAP step over" })
			vim.keymap.set("n", "<leader>dsi", dap.step_into, { desc = "DAP step into" })
			vim.keymap.set("n", "<leader>dsu", dap.step_out, { desc = "DAP step out" })
			vim.keymap.set("n", "<leader>b", dap.toggle_breakpoint, { desc = "DAP toggle breakpoint" })
			vim.keymap.set("n", "<leader>B", function()
				dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
			end, { desc = "DAP conditional breakpoint" })
			vim.keymap.set("n", "<leader>dr", dap.repl.open, { desc = "DAP REPL" })
			vim.keymap.set("n", "<leader>dl", dap.run_last, { desc = "DAP run last" })
			vim.keymap.set("n", "<leader>du", dapui.toggle, { desc = "DAP UI toggle" })

			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end
		end,
	},
}
