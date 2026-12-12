local util = require("gapped.util")

vim.pack.add({ util.url .. "neovim/nvim-lspconfig" })
require("gapped.plugins.autocomplete")

-- Each server's binary must be on $PATH
-- stylua: ignore start
local servers = {
	"bashls",     -- bun add -g bash-language-server
	"clangd",     -- dnf install clang-tools-extra
	"cssls",      -- bun add -g vscode-langservers-extracted
	"emmylua_ls", -- cargo install --locked emmylua_ls
	"fish_lsp",   -- bun add -g fish-lsp
	"html",       -- bun add -g vscode-langservers-extracted
	"jsonls",     -- bun add -g vscode-langservers-extracted
	"marksman",   -- built from source: https://github.com/artempyanykh/marksman
	"neocmake",   -- cargo install --locked neocmakelsp
	"prismals",   -- bun add -g @prisma/language-server
	"ruff",       -- uv tool install ruff
	"taplo",      -- cargo install --locked taplo-cli
	"ty",         -- uv tool install ty
	"vtsls",      -- bun add -g @vtsls/language-server
	"zls",        -- built from source: https://github.com/zigtools/zls (zig build -Doptimize=ReleaseSafe)
}
-- stylua: ignore end

vim.lsp.enable(servers)

util.new_autocmd("LspAttach", "*", function(ev)
	local client = vim.lsp.get_client_by_id(ev.data.client_id)
	if client and client:supports_method("textDocument/foldingRange") then
		vim.wo[0][0].foldexpr = vim.lsp.foldexpr
	end
end, "Prefer LSP Folding")
