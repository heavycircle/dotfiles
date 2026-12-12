local util = require("gapped.util")

vim.pack.add({ util.url .. "saghen/blink.lib", util.url .. "saghen/blink.cmp" })

local cmp = require("blink.cmp")

-- Builds in the background only when no library exists for blink's current commit (first install,
-- or after an update); the Lua matcher covers until it is done.
if not cmp.library_available() then
	vim.notify("blink.cmp: building fuzzy library in the background")
	cmp.build()
		:map(function()
			require("blink.cmp.fuzzy").set_implementation("rust")
			vim.notify("blink.cmp: fuzzy library built")
		end)
		:catch(function()
			vim.notify("blink.cmp: build failed, see :BlinkCmp build-log", vim.log.levels.ERROR)
		end)
end

cmp.setup({
	keymap = {
		preset = "default",
		["<Up>"] = { "select_prev", "fallback" },
		["<Down>"] = { "select_next", "fallback" },
		["<C-e>"] = { "accept" },
		["<C-k>"] = { "snippet_backward", "show_signature", "hide_signature", "fallback" },
	},
	completion = {
		menu = {
			winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder,CursorLine:BlinkCmpMenuSelection",
			draw = {
				columns = {
					{ "kind_icon" },
					{ "label", "label_description", gap = 1 },
					{ "kind" },
				},
				components = {
					kind_icon = {
						text = function(ctx)
							local kind_icon, _, _ = require("mini.icons").get("lsp", ctx.kind)
							return kind_icon .. " "
						end,
						highlight = function(ctx)
							local _, hl, _ = require("mini.icons").get("lsp", ctx.kind)
							return hl
						end,
					},
					kind = {
						ellipsis = false,
						width = { fill = true },
						highlight = function(ctx)
							local _, hl, _ = require("mini.icons").get("lsp", ctx.kind)
							return hl
						end,
					},
					label = { width = { fill = true, max = 60 } },
					label_description = { width = { max = 60 } },
				},
			},
		},
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 500,
		},
		-- Multi-line items would push the following lines down; preview their first line only
		ghost_text = { enabled = true, show_first_line_only = true },
	},
	fuzzy = { implementation = "prefer_rust" },
	signature = { enabled = true },
})
