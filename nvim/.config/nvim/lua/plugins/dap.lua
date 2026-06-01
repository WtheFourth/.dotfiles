local M = {}

function M.setup()
	local dap = require("dap")
	local dapview = require("dap-view")
	dapview.setup()
	require("nvim-dap-virtual-text").setup()

	dap.listeners.after.event_initialized["dapview_config"] = function() dapview.open() end
	dap.listeners.before.event_terminated["dapview_config"] = function() dapview.close() end
	dap.listeners.before.event_exited["dapview_config"] = function() dapview.close() end

	-- C# via netcoredbg
	local netcoredbg_path = vim.fn.exepath("netcoredbg")
	if netcoredbg_path == nil or netcoredbg_path == "" then
		local mason_netcoredbg = vim.fn.stdpath("data") .. "/mason/bin/netcoredbg"
		if vim.fn.filereadable(mason_netcoredbg) == 1 or vim.fn.executable(mason_netcoredbg) == 1 then
			netcoredbg_path = mason_netcoredbg
		else
			vim.notify(
				"netcoredbg executable not found. Please install it (e.g. via Mason) or add it to your PATH.",
				vim.log.levels.ERROR
			)
		end
	end
	dap.adapters.coreclr = {
		type = "executable",
		command = netcoredbg_path,
		args = { "--interpreter=vscode" },
	}
	dap.configurations.cs = {
		{
			type = "coreclr",
			name = "Launch",
			request = "launch",
			program = function()
				return vim.fn.input("Path to dll: ", vim.fn.getcwd() .. "/bin/Debug/", "file")
			end,
		},
		{
			type = "coreclr",
			name = "Attach",
			request = "attach",
			processId = require("dap.utils").pick_process,
		},
	}

	-- TS/JS via js-debug-adapter
	local js_debug_adapter = vim.fn.exepath("js-debug-adapter")
	if js_debug_adapter == "" then
		js_debug_adapter = "js-debug-adapter"
	end
	dap.adapters["pwa-node"] = {
		type = "server",
		host = "localhost",
		port = "${port}",
		executable = {
			command = js_debug_adapter,
			args = { "${port}" },
		},
	}
	for _, lang in ipairs({ "typescript", "javascript", "typescriptreact", "javascriptreact" }) do
		dap.configurations[lang] = {
			{ type = "pwa-node", request = "launch", name = "Launch file", program = "${file}", cwd = "${workspaceFolder}" },
			{ type = "pwa-node", request = "attach", name = "Attach", processId = require("dap.utils").pick_process, cwd = "${workspaceFolder}" },
		}
	end

	-- Keymaps (were lazy `keys`)
	vim.keymap.set("n", "<leader>db", function() dap.toggle_breakpoint() end, { desc = "Toggle breakpoint" })
	vim.keymap.set("n", "<leader>dc", function() dap.continue() end, { desc = "Continue" })
	vim.keymap.set("n", "<leader>di", function() dap.step_into() end, { desc = "Step into" })
	vim.keymap.set("n", "<leader>do", function() dap.step_over() end, { desc = "Step over" })
	vim.keymap.set("n", "<leader>dO", function() dap.step_out() end, { desc = "Step out" })
	vim.keymap.set("n", "<leader>dr", function() dap.restart() end, { desc = "Restart" })
	vim.keymap.set("n", "<leader>dt", function() dap.terminate() end, { desc = "Terminate" })
	vim.keymap.set("n", "<leader>du", function() dapview.toggle() end, { desc = "Toggle DAP view" })
end

return M
