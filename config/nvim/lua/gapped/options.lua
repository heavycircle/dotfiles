local util = require("gapped.util")

-- stylua: ignore start

-- General -----------------------------------------------------

vim.g.mapleader      = " "            -- Space is the leader key

vim.o.mouse          = "a"            -- Enable mouse
vim.o.mousemodel     = "extend"       -- Right-click only for extending selection
vim.o.switchbuf      = "usetab"       -- Use opened buffers when switching
vim.o.exrc           = true           -- Source project .nvim.lua files
vim.o.undofile       = true           -- Keep undo history across sessions (see :Undotree)
vim.o.inccommand     = "split"        -- Preview :s changes, including off-screen lines
vim.o.jumpoptions    = "clean,view"   -- <C-o>/<C-i> also restore the scroll position

vim.schedule(function() vim.o.clipboard = "unnamedplus" end) -- Use global clipboard

if vim.env.DISPLAY == nil and vim.env.WAYLAND_DISPLAY == nil then
	-- WezTerm ignores OSC 52 reads, so paste from the unnamed register instead of waiting on a reply
	local osc52 = require("vim.ui.clipboard.osc52")
	local function paste() return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") } end
	vim.g.clipboard = {
		name  = "OSC 52",
		copy  = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
		paste = { ["+"] = paste, ["*"] = paste },
	}
end

-- UI Changes --------------------------------------------------

vim.o.breakindent    = true                -- Indent wrapped lines to match line start
vim.o.breakindentopt = "list:-1"           -- Add padding for lists
vim.o.colorcolumn    = "+1"                -- Draw column right of max width
vim.o.cursorline     = true                -- Highlight current line
vim.o.laststatus     = 3                   -- The last window gets a status line
vim.o.linebreak      = true                -- Wrap lines at 'breakat'
vim.o.list           = true                -- Show list text indicators
vim.o.number         = true                -- Line numbers
vim.o.numberwidth    = 2                   -- Line column is 2 wide
vim.o.pumheight      = 10                  -- make popups smaller
vim.o.relativenumber = true                -- Relative line numbers
vim.o.scrolloff      = 999                 -- Keep the cursor vertically centered
vim.o.scrolloffpad   = 1                   -- ...even at the end of the file
vim.o.ruler          = false               -- Don't show coordinates
vim.o.showmode       = false               -- Don't show mode
vim.o.signcolumn     = "yes"               -- Always show sign column (less movement)
vim.o.splitbelow     = true                -- Split below
vim.o.splitkeep      = "screen"            -- Reduce scroll during split
vim.o.splitright     = true                -- Split right
vim.o.wrap           = false               -- Don't wrap lines

vim.o.cursorlineopt  = "screenline,number" -- Show cursor line per screen line
vim.o.winborder      = "single"            -- Border for floating windows
vim.o.pummaxwidth    = 100                 -- Limit maximum width of popups
vim.o.pumborder      = vim.o.winborder     -- Use window border for completion

-- Editing -----------------------------------------------------

util.set_indent(4)
vim.o.formatoptions = "rqnl1j"           -- Improve comment editing
vim.o.ignorecase    = true               -- Ignore case during search
vim.o.smartcase     = true               -- Respect case if pattern has uppercase
vim.cmd.packadd("nvim.undotree")         -- :Undotree
vim.cmd.packadd("nohlsearch")            -- Clear search highlight on idle/insert
vim.o.smartindent   = true               -- Smarter indenting
vim.o.spelloptions  = "camel"            -- Treat camelCase as different words
vim.o.virtualedit   = "block"            -- Allow going past line end in block

-- Don't put the comment leader when using 'o'.
local format_options = function()
    vim.cmd("setlocal formatoptions-=o")
end
util.new_autocmd("FileType", "*", format_options, "Proper 'formatoptions'")

vim.filetype.add({ extension = { notes = "notes" } })
vim.treesitter.language.register("markdown", "notes")

-- Folding: zc/zo/za close/open/toggle, zM/zR all (the LSP's ranges replace treesitter's, see lsp.lua)

vim.o.foldmethod    = "expr"
vim.o.foldexpr      = vim.treesitter.foldexpr
vim.o.foldlevel     = 99                 -- Open files unfolded
vim.o.foldtext      = ""                 -- Show the folded line with its highlighting

require("vim._core.ui2").enable({}) -- Message area without hit-enter prompts

-- LSP ---------------------------------------------------------

vim.lsp.inlay_hint.enable(true)

-- stylua: ignore end
