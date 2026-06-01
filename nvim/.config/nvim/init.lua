vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.options")

if vim.g.vscode then
	return
end

require("config.keymaps")

-- Plugins via vim.pack (built-in)
local pack = require("config.pack")
pack.register_build_hooks()
vim.pack.add(pack.specs)

require("config.autocmds")

-- Configure each plugin (order: theme early, then the rest)
require("plugins.colorscheme").setup()
require("plugins.treesitter").setup()
require("plugins.lsp").setup()
require("plugins.completion").setup()
require("plugins.picker").setup()
require("plugins.formatting").setup()
require("plugins.editor").setup()
require("plugins.snacks").setup()
require("plugins.git").setup()
require("plugins.dap").setup()
require("plugins.testing").setup()
