-- QoL Keymaps -------------------------------------------------

-- Keep cursor positioning when using J and K
vim.keymap.set("n", "J", "mzJ`z")

-- Better indenting
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

-- Don't put 'x' deletes in keyboard
vim.keymap.set("n", "x", '"_x')

-- Slide lines up and down
vim.keymap.set("v", "J", ":m >+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m <-2<CR>gv=gv")

-- Keep clipboard when pasting with <leader>
vim.keymap.set("x", "<leader>p", '"_dp')
vim.keymap.set({ "x", "v" }, "<leader>d", '"_d')

-- Highlight end-of-line
vim.keymap.set("n", "T", "v$h")

-- Leader Keymaps ----------------------------------------------

---Make a keymap in normal mode following <leader>.
---@param suffix string Keymap to create.
---@param cmd function|string Callback function.
---@param desc string Description of the keymap (for mini.clue).
local map_normal = function(suffix, cmd, desc)
	vim.keymap.set("n", "<leader>" .. suffix, cmd, { desc = desc })
end

local new_scratch = function()
	vim.api.nvim_win_set_buf(0, vim.api.nvim_create_buf(true, true))
end

local toggle_inlay_hints = function()
	vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end

local toggle_format_on_save = function()
	vim.g.disable_autoformat = not vim.g.disable_autoformat
	vim.notify("Format on save: " .. (vim.g.disable_autoformat and "off" or "on"))
end

-- b: Buffer
map_normal("bd", "<CMD>bd<CR>", "Buffer: Delete")
map_normal("bs", new_scratch, "Buffer: Scratch")

-- c: Code
map_normal("ca", "<CMD>lua vim.lsp.buf.code_action()<CR>", "LSP: Code Actions")
map_normal("cd", "<CMD>lua vim.lsp.buf.definition()<CR>", "LSP: Goto Definition")
map_normal("cD", "<CMD>lua vim.lsp.buf.implementation()<CR>", "LSP: Goto Implementation")
map_normal("cf", "<CMD>lua require('conform').format()<CR>", "LSP: Format")
map_normal("cF", toggle_format_on_save, "LSP: Toggle Format on Save")
map_normal("cg", "<CMD>lua require('neogen').generate()<CR>", "LSP: Generate Comment")
map_normal("ch", "<CMD>lua vim.lsp.buf.signature_help()<CR>", "LSP: Signature Help")
map_normal("ci", "<CMD>lua vim.lsp.buf.incoming_calls()<CR>", "LSP: Incoming Calls")
map_normal("cn", "<CMD>lua vim.lsp.buf.rename()<CR>", "LSP: Rename")
map_normal("co", "<CMD>lua vim.lsp.buf.outgoing_calls()<CR>", "LSP: Outgoing Calls")
map_normal("cq", toggle_inlay_hints, "LSP: Toggle Inlay Hints")
map_normal("cr", "<CMD>Pick lsp scope='references'<CR>", "LSP: References")
map_normal("cs", "<CMD>Pick lsp scope='document_symbol'<CR>", "LSP: Document Symbols")
map_normal("cS", "<CMD>Pick lsp scope='workspace_symbol_live'<CR>", "LSP: Workspace Symbols")
map_normal("ct", "<CMD>lua vim.lsp.buf.type_definition()<CR>", "LSP: Type Definition")
map_normal("cx", "<CMD>lua vim.diagnostic.open_float()<CR>", "LSP: Diagnostics")

-- d: Debug
map_normal("dB", "<CMD>DapToggleBreakpoint<CR>", "DAP: Toggle Breakpoint")
map_normal("dc", "<CMD>DapContinue<CR>", "DAP: Run/Continue")
map_normal("dC", "<CMD>lua require('dap').run_to_cursor()<CR>", "DAP: Run to Cursor")
map_normal("de", "<CMD>DapEval<CR>", "DAP: Eval")
map_normal("dg", "<CMD>lua require('dap').goto_()<CR>", "DAP: Go to Line")
map_normal("di", "<CMD>DapStepInto<CR>", "DAP: Step Into")
map_normal("dj", "<CMD>lua require('dap').down()<CR>", "DAP: Down")
map_normal("dk", "<CMD>lua require('dap').up()<CR>", "DAP: Up")
map_normal("dl", "<CMD>lua require('dap').run_last()<CR>", "DAP: Run Last")
map_normal("do", "<CMD>DapStepOut<CR>", "DAP: Step Out")
map_normal("dO", "<CMD>DapStepOver<CR>", "DAP: Step Over")
map_normal("dP", "<CMD>DapPause<CR>", "DAP: Pause")
map_normal("dr", "<CMD>DapToggleRepl<CR>", "DAP: Toggle REPL")
map_normal("ds", "<CMD>lua require('dap').session()<CR>", "DAP: Session")
map_normal("dt", "<CMD>DapTerminate<CR>", "DAP: Terminate")
map_normal("dw", "<CMD>lua require('dap.ui.widgets').hover()<CR>", "DAP: Widgets")
map_normal("du", "<CMD>lua require('dapui').toggle()<CR>", "DAP: Toggle UI")

-- e: Explorer
map_normal("e", function()
	if MiniFiles.close() then
		return
	end
	local path = vim.api.nvim_buf_get_name(0)
	MiniFiles.open(vim.uv.fs_stat(path) and path or nil, false)
end, "Explorer")

-- f: Find
map_normal("fb", "<CMD>Pick buffers<CR>", "Find: Buffers")
map_normal("fc", "<CMD>Pick colorschemes<CR>", "Find: Colorscheme")
map_normal("fd", "<CMD>Pick diagnostic<CR>", "Find: Diagnostics")
map_normal("ff", "<CMD>Pick files<CR>", "Find: Files")
map_normal("fg", "<CMD>Pick grep_live<CR>", "Find: Grep String")
map_normal("fG", "<CMD>Pick grep pattern='<cword>'<CR>", "Find: Grep Word")
map_normal("fh", "<CMD>Pick help<CR>", "Find: Help")
map_normal("fk", "<CMD>Pick keymaps<CR>", "Find: Keymaps")
map_normal("fm", "<CMD>Pick manpages<CR>", "Find: Man Pages")
map_normal("fo", "<CMD>Pick oldfiles<CR>", "Find: Recent Files")
map_normal("fr", "<CMD>Pick resume<CR>", "Find: Resume")

-- g: Git
map_normal("gb", "<CMD>Pick git_branches<CR>", "Git: Branches")
map_normal("gc", "<CMD>Pick git_commits<CR>", "Git: Commits")
map_normal("gC", "<CMD>Pick git_commits path='%'<CR>", "Git: File Commits")
map_normal("gd", "<CMD>lua MiniDiff.toggle_overlay()<CR>", "Git: Toggle Diff Overlay")
map_normal("gl", "<CMD>lua MiniGit.show_at_cursor()<CR>", "Git: Line History")
map_normal("gs", "<CMD>Pick git_hunks<CR>", "Git: Changed Hunks")

-- p: Packages
map_normal("pd", ":packdel ", "Pack: Delete")
map_normal("ps", "<CMD>packdel ++all | packupdate ++lockfile<CR>", "Pack: Sync to Config and Lockfile")
map_normal("pu", "<CMD>packupdate<CR>", "Pack: Update")

-- q: Quickfix
map_normal("q", function()
	vim.cmd(vim.fn.getqflist({ winid = 0 }).winid ~= 0 and "cclose" or "copen")
end, "Quickfix: Toggle")

-- u: Undo tree
map_normal("u", "<CMD>Undotree<CR>", "Undo Tree")
