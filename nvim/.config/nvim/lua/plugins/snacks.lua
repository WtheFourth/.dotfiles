local M = {}

function M.setup()
	local snacks = require("snacks")
	snacks.setup({
		picker = {
			enabled = true,
			sources = {
				files = { hidden = true },
				grep = { hidden = true },
				recent = { filter = { cwd = true } },
			},
		},
		dashboard = {
			enabled = true,
			preset = {
				header = table.concat({
					"███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
					"████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
					"██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
					"██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
					"██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
					"╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
					("                                           v%d.%d.%d"):format(
						vim.version().major,
						vim.version().minor,
						vim.version().patch
					),
				}, "\n"),
				keys = {
					{ icon = " ", key = "f", desc = "Find file", action = function() require("snacks").picker.files() end },
					{ icon = " ", key = "r", desc = "Recent files", action = function() require("snacks").picker.recent() end },
					{ icon = " ", key = "g", desc = "Live grep", action = function() require("snacks").picker.grep() end },
					{ icon = " ", key = "e", desc = "File browser", action = ":Oil" },
					{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
				},
			},
			-- Explicit sections omit the default "startup" stats section, which
			-- requires lazy.nvim (require("lazy.stats")). We use vim.pack instead.
			sections = {
				{ section = "header" },
				{ section = "keys", gap = 1, padding = 1 },
			},
		},
		lazygit = { enabled = true },
		notifier = { enabled = true },
		indent = { enabled = true },
		words = { enabled = true },
		quickfile = { enabled = true },
		bigfile = { enabled = true },
	})

	-- Picker
	vim.keymap.set("n", "<C-p>", function() snacks.picker.files() end, { desc = "Find files" })
	vim.keymap.set("n", "<leader>ff", function() snacks.picker.git_files() end, { desc = "Find git files" })
	vim.keymap.set("n", "<leader>fg", function() snacks.picker.grep() end, { desc = "Live grep" })
	vim.keymap.set("n", "<leader>fb", function() snacks.picker.buffers() end, { desc = "Buffers" })
	vim.keymap.set("n", "<leader>fh", function() snacks.picker.help() end, { desc = "Help tags" })
	vim.keymap.set("n", "<leader>fk", function() snacks.picker.keymaps() end, { desc = "Keymaps" })
	vim.keymap.set("n", "<leader>fr", function() snacks.picker.recent() end, { desc = "Recent files" })
	vim.keymap.set({ "n", "x" }, "<leader>fw", function() snacks.picker.grep_word() end, { desc = "Grep word under cursor" })

	-- Lazygit
	vim.keymap.set("n", "<leader>gg", function() snacks.lazygit() end, { desc = "Lazygit" })
	vim.keymap.set("n", "<leader>gf", function() snacks.lazygit.log_file() end, { desc = "Lazygit file history" })
	vim.keymap.set("n", "<leader>gl", function() snacks.lazygit.log() end, { desc = "Lazygit log" })
end

return M
