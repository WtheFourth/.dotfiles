local M = {}

function M.setup()
	require("neotest").setup({
		adapters = {
			require("neotest-dotnet"),
			require("neotest-jest")({ jestCommand = "npx jest" }),
			require("neotest-vitest"),
		},
	})

	local nt = require("neotest")
	vim.keymap.set("n", "<leader>tt", function() nt.run.run() end, { desc = "Run nearest test" })
	vim.keymap.set("n", "<leader>tf", function() nt.run.run(vim.fn.expand("%")) end, { desc = "Run file tests" })
	vim.keymap.set("n", "<leader>ts", function() nt.summary.toggle() end, { desc = "Toggle summary" })
	vim.keymap.set("n", "<leader>to", function() nt.output_panel.toggle() end, { desc = "Toggle output panel" })
	vim.keymap.set("n", "<leader>tS", function() nt.run.stop() end, { desc = "Stop" })
	vim.keymap.set("n", "<leader>td", function() nt.run.run({ strategy = "dap" }) end, { desc = "Debug nearest test" })
end

return M
