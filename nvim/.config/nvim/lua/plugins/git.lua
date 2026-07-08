local M = {}

function M.setup()
	-- diffview
	vim.keymap.set("n", "<leader>gd", "<cmd>DiffviewOpen<cr>", { desc = "Diffview open" })
	vim.keymap.set("n", "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", { desc = "Diffview file history" })
	vim.keymap.set("n", "<leader>gH", "<cmd>DiffviewFileHistory<cr>", { desc = "Diffview branch history" })
	vim.keymap.set("n", "<leader>gq", "<cmd>DiffviewClose<cr>", { desc = "Diffview close" })

	-- gitsigns
	require("gitsigns").setup({
		on_attach = function(bufnr)
			local gs = require("gitsigns")
			local function map(mode, l, r, opts)
				opts = opts or {}
				opts.buffer = bufnr
				vim.keymap.set(mode, l, r, opts)
			end

			map("n", "]h", function()
				if vim.wo.diff then
					vim.cmd.normal({ "]c", bang = true })
				else
					gs.nav_hunk("next")
				end
			end, { desc = "Next hunk" })
			map("n", "[h", function()
				if vim.wo.diff then
					vim.cmd.normal({ "[c", bang = true })
				else
					gs.nav_hunk("prev")
				end
			end, { desc = "Prev hunk" })

			map("n", "<leader>gs", gs.stage_hunk, { desc = "Stage hunk" })
			map("v", "<leader>gs", function()
				local start_line = vim.fn.line(".")
				local end_line = vim.fn.line("v")
				if start_line > end_line then
					start_line, end_line = end_line, start_line
				end
				gs.stage_hunk({ start_line, end_line })
			end, { desc = "Stage hunk" })
			map("n", "<leader>gu", gs.undo_stage_hunk, { desc = "Undo stage hunk" })
			map("n", "<leader>gr", gs.reset_hunk, { desc = "Reset hunk" })
			map("n", "<leader>gS", gs.stage_buffer, { desc = "Stage buffer" })
			map("n", "<leader>gR", gs.reset_buffer, { desc = "Reset buffer" })
			map("n", "<leader>gp", gs.preview_hunk, { desc = "Preview hunk" })
			map("n", "<leader>gb", function()
				gs.blame_line({ full = true })
			end, { desc = "Blame line" })
			map("n", "<leader>gB", gs.toggle_current_line_blame, { desc = "Toggle line blame" })
			map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", { desc = "Select hunk" })
		end,
	})
end

return M
