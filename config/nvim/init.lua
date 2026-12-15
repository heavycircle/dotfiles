vim.loader.enable() -- Cache compiled Lua modules (~20% faster startup)

-- Everything here runs before project `.nvim.lua` files.

require("my.options")
require("my.keymaps")
require("my.autocmds")
require("my.mini")

require("my.ui.appearance")
require("my.ui.colorscheme")
require("my.ui.diagnostics")

require("my.plugins.treesitter")
require("my.plugins.dap")
require("my.plugins.lsp")

require("my.plugins.autocomplete")
require("my.plugins.docs")
require("my.plugins.format")
