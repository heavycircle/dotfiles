local util = require("gapped.util")

vim.api.nvim_create_user_command("W", "w", {})

util.new_autocmd("TextPutPost", "*", function()
	vim.hl.hl_op()
end, "Highlight Pasted Text")
vim.api.nvim_create_user_command("Q", "q", {})

-- Read-only windows close with `q` instead of starting a macro recording
util.new_autocmd("FileType", { "help", "qf", "dap-float" }, function(ev)
	vim.keymap.set("n", "q", "<CMD>close<CR>", { buffer = ev.buf, desc = "Close window" })
end, "Close With q")

util.new_autocmd("VimEnter", "*", function()
	if vim.fn.argc() == 0 then
		return
	end

	local path = vim.fn.argv(0)
	if vim.fn.isdirectory(path) == 1 then
		vim.api.nvim_set_current_dir(path)
	end
end, "Fix Current Directory given argument")
