local util = require("gapped.util")

vim.pack.add({ util.url .. "stevearc/conform.nvim" })
local conform = require("conform")

conform.setup({
	default_format_opts = {
		lsp_format = "fallback",
	},
	formatters = {
		fish_indent_tabs = {
			command = "sh",
			args = { "-c", "fish_indent | unexpand --first-only -t 4" },
		},
		prettier = { prepend_args = { "--prose-wrap", "preserve" } },
	},
	-- stylua: ignore start
	formatters_by_ft = {
		bash = { "shfmt" },                                  -- dnf install shfmt
		c = { "clang-format" },                              -- see clangd in lsp.lua
		cmake = { "cmake_format" },                          -- uv tool install cmakelang
		cpp = { "clang-format" },
		css = { "prettier" },                                -- bun add -g prettier
		fish = { "fish_indent_tabs" },                       -- fish_indent ships with fish
		html = { "prettier" },
		lua = { "stylua" },                                  -- cargo install --locked stylua
		json = { "prettier" },
		jsonc = { "prettier" },
		markdown = { "prettier" },
		javascript = { "prettier" },
		javascriptreact = { "prettier" },
		typescript = { "prettier" },
		typescriptreact = { "prettier" },
		python = { "ruff_format", "ruff_organize_imports" }, -- see ruff in lsp.lua
		sh = { "shfmt" },
		zig = { "zigfmt" },                                  -- zig fmt, ships with zig (https://ziglang.org/download)
		zsh = { "shfmt" },
	},
	-- stylua: ignore end
})

-- Format on save
local doc_format = function(ev)
	if vim.g.disable_autoformat then
		return
	end
	conform.format({ bufnr = ev.buf })
end
util.new_autocmd("BufWritePre", "*", doc_format, "Format on Save")
