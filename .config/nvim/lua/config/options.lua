vim.cmd.colorscheme "catppuccin"
vim.g.mapleader = " "

vim.o.number = true
vim.o.relativenumber = true
vim.o.wrap = false
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.swapfile = false
vim.o.numberwidth = 3
vim.o.signcolumn = 'yes:2'
vim.o.termguicolors = true
vim.o.mouse = "a"
vim.o.cursorline = true
vim.o.foldmethod = "indent"
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.o.foldtext = ""
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.jumpoptions = 'view'
vim.o.timeoutlen = 1000
vim.o.updatetime = 200
vim.o.clipboard = "unnamedplus"

local border = "solid" -- "single", "double", "rounded", "solid", "shadow"

vim.diagnostic.config({
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = " ",
			[vim.diagnostic.severity.WARN]  = " ",
			[vim.diagnostic.severity.HINT]  = " ",
			[vim.diagnostic.severity.INFO]  = " ",
		},
	},
	-- Show diagnostic message inline at the end of the line
	virtual_text = {
		prefix = "●",
		spacing = 4,
	},
	update_in_insert = false,
	float = {
		border = border
	},
})


local orig_open_floating_preview = vim.lsp.util.open_floating_preview
function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
  opts = opts or {}
  opts.border = opts.border or border
  return orig_open_floating_preview(contents, syntax, opts, ...)
end

