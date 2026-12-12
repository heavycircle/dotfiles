vim.loader.enable() -- Cache compiled Lua modules (~20% faster startup)

-- Everything here runs before project `.nvim.lua` files (`:h startup`), so those override it
require("gapped.options")
require("gapped.keymaps")
require("gapped.autocmds")
require("gapped.mini")

require("gapped.ui.appearance")
require("gapped.ui.colorscheme")
require("gapped.ui.diagnostics")

require("gapped.plugins.treesitter")
require("gapped.plugins.dap")
require("gapped.plugins.lsp")

require("gapped.plugins.autocomplete")
require("gapped.plugins.docs")
require("gapped.plugins.format")
