local M = {}

function M.setup()
	require("nvim-treesitter").setup()
	-- Parsers install via the PackChanged hook; install synchronously on first run
	-- if none are present yet.
	if #vim.fn.glob(vim.fn.stdpath("data") .. "/site/parser/*", true, true) == 0 then
		pcall(function()
			require("nvim-treesitter").install(require("config.ts_parsers"))
		end)
	end

	local sel = require("nvim-treesitter-textobjects.select")
	local map = function(lhs, obj, desc)
		vim.keymap.set({ "x", "o" }, lhs, function()
			sel.select_textobject(obj, "textobjects")
		end, { desc = desc })
	end
	map("af", "@function.outer", "around function")
	map("if", "@function.inner", "inner function")
	map("ac", "@class.outer", "around class")
	map("ic", "@class.inner", "inner class")
	map("ap", "@parameter.outer", "around parameter")
	map("ip", "@parameter.inner", "inner parameter")
end

return M
