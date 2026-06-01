local M = {}

function M.setup()
	require("oil").setup({
		view_options = {
			show_hidden = true,
		},
	})
end

return M
