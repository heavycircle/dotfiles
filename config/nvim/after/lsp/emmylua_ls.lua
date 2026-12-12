-- Adjust semantic token highlighting
vim.api.nvim_set_hl(0, "@lsp.type.keyword.lua", { fg = "NONE" })
vim.api.nvim_set_hl(0, "@lsp.mod.documentation.lua", { link = "Statement" })

-- Neovim's runtime, every vim.pack plugin, and luarocks modules
local library = { vim.env.VIMRUNTIME }
vim.list_extend(library, vim.fn.glob(vim.fn.stdpath("data") .. "/site/pack/*/*/*", false, true))
vim.list_extend(library, vim.fn.glob(vim.fn.expand("~/.luarocks/share/lua/5.*"), false, true))

return {
	settings = {
		emmylua = {
			diagnostics = {
				disable = { "undefined-global" },
			},
			runtime = { version = "LuaJIT" },
			semanticTokens = { enable = true },
			workspace = {
				library = library,
				ignoreDir = { "dual", "deps" },
			},
		},
	},
}
