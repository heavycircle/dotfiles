local M = {}

-- Base for every plugin and parser download.
-- Set in fish using `set -Ux NVIM_GIT_MIRROR <url>`.
M.url = vim.env.NVIM_GIT_MIRROR or "https://github.com/"

local group = vim.api.nvim_create_augroup("gapped", {})

---Create an autocommand in the shared `gapped` group.
---@param event vim.api.keyset.events|vim.api.keyset.events[] The event or events to trigger this callback.
---@param pattern string|string[] The pattern(s) to match.
---@param callback fun(args: vim.api.keyset.create_autocmd.callback_args) The function to call on trigger.
---@param desc? string Optional description for the autocommand.
M.new_autocmd = function(event, pattern, callback, desc)
	vim.api.nvim_create_autocmd(event, { group = group, pattern = pattern, callback = callback, desc = desc })
end

---Indent with `width`-wide tabs; also callable from a project `.nvim.lua`.
---@param width integer Width of one indent level.
M.set_indent = function(width)
	vim.o.shiftwidth = width
	vim.o.tabstop = width
end

local muted_fg = {
	["catppuccin-mocha"] = "#585b70",
	["kanagawa"] = "#625e5a", -- kanagawa reports its name without the variant
}

---Subdued foreground for the active colorscheme, falling back to its Comment color.
---@return string|nil
M.muted_fg = function()
	if muted_fg[vim.g.colors_name] then
		return muted_fg[vim.g.colors_name]
	end

	local fg = vim.api.nvim_get_hl(0, { name = "Comment", link = false }).fg
	return fg and string.format("#%06x", fg)
end

return M
