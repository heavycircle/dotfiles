local util = require("gapped.util")

vim.pack.add({
	util.url .. "catppuccin/nvim",
	util.url .. "rebelot/kanagawa.nvim",
	util.url .. "EdenEast/nightfox.nvim",
})

require("catppuccin").setup({
	flavour = "mocha",
	transparent_background = true,
	show_end_of_buffer = true,
	term_colors = false,
	integrations = { fzf = true },
})

require("kanagawa").setup({
	theme = "dragon",
	transparent = true,
	terminalColors = false,
	colors = {
		-- Let the transparent background show through the sign/number column too
		theme = { all = { ui = { bg_gutter = "none" } } },
	},
})

require("nightfox").setup({
	options = {
		transparent = true,
	},
})

-- Default colorscheme if not saved already.
local saved = vim.fs.joinpath(vim.fn.stdpath("state"), "colorscheme")
local ok, lines = pcall(vim.fn.readfile, saved)
if not (ok and lines[1] and pcall(vim.cmd.colorscheme, lines[1])) then
	vim.cmd.colorscheme("catppuccin-mocha")
end

util.new_autocmd("ColorScheme", "*", function(ev)
	vim.fn.writefile({ ev.match }, saved)
end, "Remember Colorscheme")
