vim.keymap.set("n", "gK", function()
	vim.cmd("Man 3 " .. vim.fn.expand("<cword>"))
end, { buffer = true })
