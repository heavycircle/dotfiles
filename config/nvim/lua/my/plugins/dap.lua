local util = require("my.util")

vim.pack.add({
	util.url .. "nvim-neotest/nvim-nio",
	util.url .. "mfussenegger/nvim-dap",
	util.url .. "theHamsta/nvim-dap-virtual-text",
	util.url .. "rcarriga/nvim-dap-ui",
})

local dap, dapui = require("my.plugins.dap"), require("dapui")
dap.listeners.before.attach.dapui_config = function()
	dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
	dapui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
	dapui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
	dapui.close()
end
dapui.setup({})
require("nvim-dap-virtual-text").setup({})

dap.adapters.codelldb = {
	type = "server",
	port = "${port}",
	executable = { command = "codelldb", args = { "--port", "${port}" } },
}
dap.configurations.c = {
	{
		name = "Launch file",
		type = "codelldb",
		request = "launch",
		program = function()
			return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
		end,
		cwd = "${workspaceFolder}",
		stopOnEntry = false,
		runInTerminal = true,
	},
}
dap.configurations.cpp = dap.configurations.c

dap.adapters.python = function(cb, config)
	if config.request == "launch" then
		cb({ type = "executable", command = "debugpy-adapter", options = { source_filetype = "python" } })
	end
end
dap.configurations.python = {
	{
		type = "python",
		request = "launch",
		name = "Launch file",
		program = "${file}",
		pythonPath = function()
			local venv = vim.env.VIRTUAL_ENV
			return venv and venv .. "/bin/python3" or "python3"
		end,
	},
}
