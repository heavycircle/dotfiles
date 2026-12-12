local util = require("gapped.util")

vim.pack.add({ util.url .. "nvim-mini/mini.nvim" })

require("mini.basics").setup({
	options = { basic = false },
	mappings = { windows = true, move_with_alt = true, search = true },
})

-- mini.basics takes <C-l> for window nav, which hides the default |mcursor-clear|
local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")
vim.keymap.set("n", "<C-l>", function()
	if #vim.api.nvim_buf_get_extmarks(0, mc_ns, 0, -1, { limit = 1 }) == 0 then
		return vim.cmd.wincmd("l")
	end
	vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end, { desc = "Clear multicursors or focus right window" })

require("mini.extra").setup()
require("mini.misc").setup_restore_cursor()

local hipatterns = require("mini.hipatterns")
local hi_words = MiniExtra.gen_highlighter.words
hipatterns.setup({
	highlighters = {
		fixme = hi_words({ "FIXME", "Fixme", "fixme" }, "MiniHipatternsFixme"),
		hack = hi_words({ "HACK", "Hack", "hack" }, "MiniHipatternsHack"),
		todo = hi_words({ "TODO", "Todo", "todo" }, "MiniHipatternsTodo"),
		note = hi_words({ "NOTE", "Note", "note" }, "MiniHipatternsNote"),
		hex_color = hipatterns.gen_highlighter.hex_color(),
	},
})

require("mini.notify").setup({
	window = {
		winblend = vim.o.winblend,
	},
})

require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()
MiniIcons.tweak_lsp_kind()

local ai = require("mini.ai")
ai.setup({
	-- Keep an/in/al/il for the built-in treesitter-node and line text objects
	mappings = { around_next = "aN", inside_next = "iN", around_last = "aL", inside_last = "iL" },
	custom_textobjects = {
		F = ai.gen_spec.treesitter({ a = "@function.outer", i = "@function.inner" }),
		c = ai.gen_spec.treesitter({ a = "@class.outer", i = "@class.inner" }),
	},
})
require("mini.indentscope").setup()
require("mini.pairs").setup({ modes = { insert = true, command = true, terminal = false } })
require("mini.surround").setup()

-- Picker (replaces telescope); also backs vim.ui.select, so z=, :browse oldfiles, ... use it
-- <C-Space> is taken by the OS input-method switch
require("mini.pick").setup({ mappings = { refine = "<C-e>" } })
vim.ui.select = MiniPick.ui_select

-- Statusline and git (replace lualine and gitsigns)
local stl = require("mini.statusline")
local python_venv = function()
	if vim.bo.filetype ~= "python" then
		return ""
	end
	local venv = vim.env.VIRTUAL_ENV_PROMPT
	return venv and ("(" .. vim.fn.fnamemodify(venv, ":t") .. ")") or "Global"
end
-- mode | branch, diff | file .......... recording, diagnostics | venv, filetype | line:col
stl.setup({
	content = {
		active = function()
			local mode, mode_hl = stl.section_mode({})
			local reg = vim.fn.reg_recording()
			return stl.combine_groups({
				{ hl = mode_hl, strings = { mode } },
				{ hl = "MiniStatuslineDevinfo", strings = { stl.section_git({}), stl.section_diff({}) } },
				"%<",
				{ hl = "MiniStatuslineFilename", strings = { "%f%m%r" } },
				"%=",
				{
					hl = "MiniStatuslineDevinfo",
					strings = { reg ~= "" and ("recording @" .. reg) or "", stl.section_diagnostics({}) },
				},
				{ hl = "MiniStatuslineFileinfo", strings = { python_venv(), vim.bo.filetype } },
				{ hl = mode_hl, strings = { "%l:%v" } },
			})
		end,
	},
})
require("mini.git").setup()
require("mini.diff").setup({ view = { style = "sign", signs = { add = "┃", change = "┃", delete = "_" } } })

-- File explorer (replaces oil): edit the listing like a buffer, then `=` or <C-s> applies it
require("mini.files").setup({
	mappings = { go_in_plus = "<CR>", go_out_plus = "-" },
	windows = { preview = true, width_focus = 35, width_preview = 60 },
})
util.new_autocmd("User", "MiniFilesBufferCreate", function(ev)
	local buf = ev.data.buf_id
	vim.keymap.set("n", "<Esc>", MiniFiles.close, { buffer = buf, desc = "Close explorer" })
	vim.keymap.set("n", "<C-s>", MiniFiles.synchronize, { buffer = buf, desc = "Apply changes" })
	-- Let :w apply the edits like oil
	vim.bo[buf].buftype = "acwrite"
	vim.api.nvim_create_autocmd("BufWriteCmd", {
		buffer = buf,
		callback = function()
			MiniFiles.synchronize()
			vim.bo[buf].modified = false
		end,
	})
end, "Explorer Keymaps")
-- The explorer redraws its own listing; only count the user's edits as unsaved
util.new_autocmd("User", "MiniFilesBufferUpdate", function(ev)
	vim.bo[ev.data.buf_id].modified = false
end, "Explorer Modified State")

-- Key hints after a prefix (<Leader>, g, z, [, ], <C-w>, marks, registers)
local clue = require("mini.clue")
clue.setup({
	triggers = {
		{ mode = { "n", "x" }, keys = "<Leader>" },
		{ mode = { "n", "x" }, keys = "g" },
		{ mode = { "n", "x" }, keys = "z" },
		{ mode = { "n", "x" }, keys = "'" },
		{ mode = { "n", "x" }, keys = "`" },
		{ mode = { "n", "x" }, keys = '"' },
		{ mode = { "i", "c" }, keys = "<C-r>" },
		{ mode = "n", keys = "<C-w>" },
		{ mode = "n", keys = "[" },
		{ mode = "n", keys = "]" },
	},
	clues = {
		{ mode = "n", keys = "<Leader>b", desc = "+Buffer" },
		{ mode = "n", keys = "<Leader>c", desc = "+Code" },
		{ mode = "n", keys = "<Leader>d", desc = "+Debug" },
		{ mode = "n", keys = "<Leader>f", desc = "+Find" },
		{ mode = "n", keys = "<Leader>g", desc = "+Git" },
		{ mode = "n", keys = "<Leader>p", desc = "+Pack" },
		clue.gen_clues.builtin_completion(),
		clue.gen_clues.g(),
		clue.gen_clues.marks(),
		clue.gen_clues.registers(),
		clue.gen_clues.windows(),
		clue.gen_clues.z(),
	},
})
