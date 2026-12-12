local util = require("gapped.util")

vim.pack.add({ util.url .. "danymat/neogen" })

require("neogen").setup({
	languages = {
		cpp = { template = { annotation_convention = "doxygen" } },
		python = {
			template = {
				annotation_convention = "google_docstrings",
				add_parameter_types = true,
			},
		},
		typescript = { template = { annotation_convention = "tsdoc" } },
		typescriptreact = { template = { annotation_convention = "tsdoc" } },
	},
	snippet_engine = "nvim",
})
