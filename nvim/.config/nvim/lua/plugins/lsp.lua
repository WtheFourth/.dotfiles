local M = {}

function M.setup()
	local servers = require("config.servers")

	require("mason").setup({
		registries = {
			"github:mason-org/mason-registry",
			"github:Crashdummyy/mason-registry",
		},
	})

	require("mason-lspconfig").setup({ ensure_installed = servers })
	vim.lsp.enable(servers)

	require("mason-tool-installer").setup({
		ensure_installed = { "prettierd", "prettier", "rubocop", "stylua", "netcoredbg", "js-debug-adapter" },
	})

	require("roslyn").setup({})
end

return M
