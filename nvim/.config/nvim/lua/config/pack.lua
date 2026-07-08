local M = {}

-- All plugin repos. Order matters: dependencies precede dependents.
-- vim.pack.add loads everything eagerly (no lazy-loading).
M.specs = {
	-- Core / library deps first
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{ src = "https://github.com/nvim-mini/mini.icons" },

	-- Treesitter (main branch — requires nvim 0.12+)
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects", version = "main" },

	-- LSP / Mason
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/williamboman/mason.nvim" },
	{ src = "https://github.com/williamboman/mason-lspconfig.nvim" },
	{ src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim" },
	{ src = "https://github.com/seblyng/roslyn.nvim" },

	-- Completion (pin to v1)
	{ src = "https://github.com/saghen/blink.cmp", version = "v1" },

	-- Colorscheme
	{ src = "https://github.com/folke/tokyonight.nvim" },
	{ src = "https://github.com/catppuccin/nvim" },

	-- Editor UX
	{ src = "https://github.com/folke/which-key.nvim" },
	{ src = "https://github.com/echasnovski/mini.statusline" },
	{ src = "https://github.com/folke/flash.nvim" },
	{ src = "https://github.com/folke/trouble.nvim" },
	{ src = "https://github.com/echasnovski/mini.ai" },
	{ src = "https://github.com/echasnovski/mini.surround" },
	{ src = "https://github.com/echasnovski/mini.pairs" },

	-- Files / picker / git
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/folke/snacks.nvim" },
	{ src = "https://github.com/sindrets/diffview.nvim" },
	{ src = "https://github.com/lewis6991/gitsigns.nvim" },

	-- Formatting
	{ src = "https://github.com/stevearc/conform.nvim" },

	-- DAP
	{ src = "https://github.com/mfussenegger/nvim-dap" },
	{ src = "https://github.com/igorlfs/nvim-dap-view" },
	{ src = "https://github.com/theHamsta/nvim-dap-virtual-text" },

	-- Testing
	{ src = "https://github.com/nvim-neotest/nvim-nio" },
	{ src = "https://github.com/antoinemadec/FixCursorHold.nvim" },
	{ src = "https://github.com/Issafalcon/neotest-dotnet" },
	{ src = "https://github.com/nvim-neotest/neotest-jest" },
	{ src = "https://github.com/marilari88/neotest-vitest" },
	{ src = "https://github.com/nvim-neotest/neotest" },
}

-- Build hooks: vim.pack fires PackChanged on install/update.
-- We run plugin-specific build steps here (replaces lazy's `build`).
function M.register_build_hooks()
	vim.api.nvim_create_autocmd("PackChanged", {
		callback = function(ev)
			local data = ev.data or {}
			local name = data.spec and data.spec.name or ""
			local kind = data.kind -- "install" | "update" | "delete"

			if kind == "delete" then
				return
			end

			if name == "nvim-treesitter" then
				-- Reinstall/refresh parsers after install or update.
				local ok, ts = pcall(require, "nvim-treesitter")
				if ok and ts.install then
					ts.install(require("config.ts_parsers"))
				end
			elseif name == "blink.cmp" then
				-- blink builds its Rust fuzzy matcher; the prebuilt binary is
				-- fetched automatically for tagged versions, so no explicit cargo
				-- step is required for the v1 release line.
				vim.notify("blink.cmp updated", vim.log.levels.INFO)
			end
		end,
	})
end

return M
