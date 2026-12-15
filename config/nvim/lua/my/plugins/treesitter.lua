local util = require("my.util")

util.new_autocmd("PackChanged", "*", function(ev)
	local name, kind = ev.data.spec.name, ev.data.kind
	if name == "nvim-treesitter" and kind == "update" then
		if not ev.data.active then
			vim.cmd.packadd(name)
		end

		vim.cmd("TSUpdate")
	end
end, "Update Treesitter Parsers")

-- Fired by nvim-treesitter after it (re)loads its parser table, before any download.
util.new_autocmd("User", "TSUpdate", function()
	for _, parser in pairs(require("nvim-treesitter.parsers")) do
		local info = parser.install_info
		if info and info.url then
			info.url = info.url:gsub("^https://github%.com/", util.url)
		end
	end
end, "Mirror Treesitter Parser URLs")

vim.pack.add({
	util.url .. "nvim-treesitter/nvim-treesitter-textobjects",
	util.url .. "nvim-treesitter/nvim-treesitter",
})

local ts = require("nvim-treesitter")

-- Install steps echo one line each; keep them in :TSLog only (warnings and errors still show)
-- shortcut: patches nvim-treesitter's logger, drop if it gains a quiet install option
local Logger = require("nvim-treesitter.log").Logger
Logger.info = Logger.debug

-- Start highlighting/indent, installing the parser in the background on first use of a language
local start = function(buf)
	if not vim.api.nvim_buf_is_valid(buf) or not pcall(vim.treesitter.start, buf) then
		return false
	end

	-- Python's TS indent dedents to col 0 after a comprehension or comment that ends a block
	if vim.bo[buf].filetype ~= "python" then
		vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end
	return true
end

local available = ts.get_available()
util.new_autocmd("FileType", "*", function(ev)
	local lang = vim.treesitter.language.get_lang(ev.match)
	if start(ev.buf) or not vim.list_contains(available, lang) then
		return
	end

	ts.install(lang):await(vim.schedule_wrap(function(err, ok)
		if err or not ok then
			return vim.notify("Treesitter: failed to install " .. lang .. " (see :TSLog)", vim.log.levels.WARN)
		end
		vim.notify("Treesitter: installed " .. lang)
		start(ev.buf)
	end))
end, "Start Treesitter")
