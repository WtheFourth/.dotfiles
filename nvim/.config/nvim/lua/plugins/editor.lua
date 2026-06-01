local M = {}

function M.setup()
	-- mini.icons (canonical setup + devicons mock)
	require("mini.icons").setup()
	require("mini.icons").mock_nvim_web_devicons()

	-- which-key
	require("which-key").setup({})
	require("which-key").add({
		{ "<leader>c", group = "Code" },
		{ "<leader>cc", group = "Comment" },
		{ "<leader>f", group = "Find" },
		{ "<leader>d", group = "Debug" },
		{ "<leader>g", group = "Git" },
		{ "<leader>x", group = "Diagnostics" },
		{ "<leader>t", group = "Test" },
	})
	vim.keymap.set("n", "<leader>?", function()
		require("which-key").show({ global = true })
	end, { desc = "Which key?" })

	-- mini.statusline
	local statusline = require("mini.statusline")
	statusline.setup({
		content = {
			active = function()
				local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
				mode = "\u{e7c5} " .. mode:upper()
				local git = statusline.section_git({ trunc_width = 40, icon = "\u{e0a0}" })
				local diff = statusline.section_diff({ trunc_width = 75, icon = "\u{f440}" })
				local diagnostics = statusline.section_diagnostics({
					trunc_width = 75,
					signs = { ERROR = "\u{f659} ", WARN = "\u{f529} ", INFO = "\u{f7fc} ", HINT = "\u{f0335} " },
				})
				local filename = statusline.section_filename({ trunc_width = 140 })
				local fileinfo = statusline.section_fileinfo({ trunc_width = 120 })
				local location = statusline.section_location({ trunc_width = 75 })
				local search = statusline.section_searchcount({ trunc_width = 75 })

				local lsp_names = vim.iter(vim.lsp.get_clients({ bufnr = 0 }))
					:map(function(c)
						return c.name
					end)
					:totable()
				local lsp = #lsp_names > 0 and "\u{f085} " .. table.concat(lsp_names, ", ") or ""

				return statusline.combine_groups({
					{ hl = mode_hl, strings = { mode } },
					{ hl = "MiniStatuslineDevinfo", strings = { git, diff, diagnostics } },
					"%<",
					{ hl = "MiniStatuslineFilename", strings = { filename } },
					"%=",
					{ hl = "MiniStatuslineDevinfo", strings = { lsp } },
					{ hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
					{ hl = mode_hl, strings = { search, location } },
				})
			end,
		},
	})

	-- flash
	require("flash").setup({
		modes = {
			search = { enabled = true },
			char = { enabled = false },
		},
	})
	vim.keymap.set({ "n", "x", "o" }, "s", function() require("flash").jump() end, { desc = "Flash jump" })
	vim.keymap.set({ "n", "x", "o" }, "S", function() require("flash").treesitter() end, { desc = "Flash treesitter" })
	vim.keymap.set("o", "r", function() require("flash").remote() end, { desc = "Flash remote" })
	vim.keymap.set({ "o", "x" }, "R", function() require("flash").treesitter_search() end, { desc = "Flash treesitter search" })
	vim.keymap.set("c", "<C-s>", function() require("flash").toggle() end, { desc = "Flash toggle search" })

	-- trouble
	require("trouble").setup({
		modes = {
			preview_right = {
				mode = "diagnostics",
				filter = { severity = vim.diagnostic.severity.ERROR },
				preview = {
					type = "split",
					relative = "win",
					position = "right",
					size = 0.5,
				},
			},
		},
	})
	vim.keymap.set("n", "<leader>xx", "<cmd>Trouble preview_right toggle<cr>", { desc = "Diagnostics (Trouble)" })
	vim.keymap.set("n", "<leader>xX", "<cmd>Trouble preview_right toggle filter.buf=0<cr>", { desc = "Buffer Diagnostics (Trouble)" })
	vim.keymap.set("n", "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", { desc = "Symbols (Trouble)" })
	vim.keymap.set("n", "<leader>cl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", { desc = "LSP refs (Trouble)" })
	vim.keymap.set("n", "<leader>xL", "<cmd>Trouble loclist toggle<cr>", { desc = "Location List (Trouble)" })
	vim.keymap.set("n", "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", { desc = "Quickfix List (Trouble)" })

	-- mini.ai / mini.surround / mini.pairs
	require("mini.ai").setup({ n_lines = 500 })
	require("mini.surround").setup({
		mappings = {
			add = "gza",
			delete = "gzd",
			find = "gzf",
			find_left = "gzF",
			highlight = "gzh",
			replace = "gzr",
			update_n_lines = "gzn",
		},
	})
	require("mini.pairs").setup({})
end

return M
