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

vim.keymap.set('i', 'jk', '<ESC>', { nowait = true})
vim.keymap.set('i', 'jK', '<ESC>', { nowait = true})
vim.keymap.set('i', 'kj', '<ESC>', { nowait = true})
vim.keymap.set('n', '<leader>e', '<Cmd>Neotree toggle<CR>')
vim.keymap.set('n', '<leader>h', '<Cmd>noh<CR>')

vim.keymap.set('n', '<leader>fm', function() require('mini.files').open() end)

-- Buffer Keymaps
vim.keymap.set('n', 'H', '<Cmd>BufferLineCyclePrev<CR>')
vim.keymap.set('n', 'L', '<Cmd>BufferLineCycleNext<CR>')
vim.keymap.set('n', '<leader>bh', '<Cmd>BufferLineMovePrev<CR>')
vim.keymap.set('n', '<leader>bl', '<Cmd>BufferLineMoveNext<CR>')
vim.keymap.set('n', '<leader>bd', '<Cmd>bd<CR>')

-- Window navigation using <leader>w + hjkl
vim.keymap.set("n", "<leader>wh", "<C-w>h", { desc = "Go to Left Window" })
vim.keymap.set("n", "<leader>wj", "<C-w>j", { desc = "Go to Lower Window" })
vim.keymap.set("n", "<leader>wk", "<C-w>k", { desc = "Go to Upper Window" })
vim.keymap.set("n", "<leader>wl", "<C-w>l", { desc = "Go to Right Window" })

-- Close current window
vim.keymap.set("n", "<leader>wc", "<C-w>c", { desc = "Close Current Window" })


vim.keymap.set("n", "<leader>ud", function()
  local is_enabled = vim.diagnostic.is_enabled()
  vim.diagnostic.enable(not is_enabled)
  vim.notify("Diagnostics " .. (not is_enabled and "enabled" or "disabled"))
end, { desc = "Toggle Diagnostics" })


vim.cmd.packadd("snacks.nvim")
_G.Snacks = require('snacks')

Snacks.setup({
	input = {enabled = true },
})

vim.keymap.set('n', '<leader>.', function() Snacks.scratch() end)
vim.keymap.set('n', '<leader>gr', function() Snacks.picker.lsp_references() end)

local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Highlight yanked text
local highlight_group = augroup('YankHighlight', { clear = true })
autocmd('TextYankPost', {
	pattern = '*',
	callback = function()
		vim.highlight.on_yank({ timeout = 170 })
	end,
	group = highlight_group,
})

-- Force instant visual refresh when LSP diagnostics are cleared or updated
vim.api.nvim_create_autocmd("DiagnosticChanged", {
  group = vim.api.nvim_create_augroup("UserDiagnosticRedraw", { clear = true }),
  callback = function()
    vim.cmd("redraw")
  end,
})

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
	update_in_insert = false;
	-- Highlight the whole line number in the gutter
	-- numhl = true,
	-- Keep diagnostic float windows bordered
	-- float = {
	--   border = "rounded",
	-- },
})


-- LSP keymaps
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
	callback = function(event)
		vim.keymap.set('n', 'gd', vim.lsp.buf.definition)
		vim.keymap.set('n', 'gD', vim.lsp.buf.declaration)
		vim.keymap.set('n', 'gi', vim.lsp.buf.implementation)
		vim.keymap.set('n', 'go', vim.lsp.buf.type_definition)
		-- vim.keymap.set('n', 'gr', vim.lsp.buf.references)

		vim.keymap.set('n', 'K', vim.lsp.buf.hover)

		vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename)
		vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action)

		vim.keymap.set('n', '<leader>cf', function()
			vim.lsp.buf.format({ async = true })
		end)

		vim.keymap.set('n', ']d', function() vim.diagnostic.jump({ count = -1, float = true }) end)
		vim.keymap.set('n', 'd]', function() vim.diagnostic.jump({ count = 1, float = true }) end)
		vim.keymap.set('n', ']e',
			function() vim.diagnostic.jump({ count = 1, severity = vim.diagnostic.severity.ERROR, float = true }) end)

		vim.keymap.set('n', '<leader>ce', vim.diagnostic.open_float)
		vim.keymap.set('n', '<leader>cq', vim.diagnostic.setloclist)
		vim.keymap.set('n', '<leader>cr', vim.lsp.buf.rename)
	end
})

vim.pack.add({
	{ src = 'https://github.com/nvim-treesitter/nvim-treesitter' }, -- treesitter
	{ src = 'https://github.com/akinsho/bufferline.nvim' },      -- bufferline



	-- file explorers
	{
		src = 'https://github.com/nvim-neo-tree/neo-tree.nvim',
		version = vim.version.range('3')
	},
	{ src = 'https://github.com/nvim-mini/mini.files', version = 'stable' },
	-- dependencies
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/MunifTanjim/nui.nvim",
	-- optional, but recommended
	"https://github.com/nvim-tree/nvim-web-devicons",




	-- LSP stuff
	{ src = 'https://github.com/neovim/nvim-lspconfig' }, -- lsp nvim-lspconfig
	{
		src = 'https://github.com/saghen/blink.cmp',   -- completions
		version = "v1",
	},

	{ src = 'https://github.com/nvim-lua/plenary.nvim' }, -- used by other plugins
	{ src = 'https://github.com/nvim-mini/mini.icons' }, -- icons
	{ src = 'https://github.com/onsails/lspkind.nvim' }, -- lsp icons
	{ src = 'https://github.com/nvim-mini/mini.pairs' }, -- icons
	{ src = 'https://github.com/folke/snacks.nvim' },   -- QOL plugins
	{ src = 'https://github.com/folke/persistence.nvim' }, -- session management
})


-- Initialize persistence.nvim
require("persistence").setup({
	-- Directory where session files are saved
	dir = vim.fn.stdpath("state") .. "/sessions/",
	options = { "buffers", "curdir", "tabpages", "winsize", "help", "globals" },
})

-- Quit Neovim (save session automatically on exit)
vim.keymap.set("n", "<leader>sq", ":wa<CR> <cmd>qa<cr>", { desc = "Quit All" })

-- Restore current directory session
vim.keymap.set("n", "<leader>sr", function()
	require("persistence").load()
end, { desc = "Restore Session" })

-- file explorer
require('neo-tree').setup({
})

require('mini.pairs').setup()
require('mini.files').setup()

require("bufferline").setup {}

local treesitter = require("nvim-treesitter")
treesitter.setup({
	-- Directory where parsers and queries will be placed
	install_dir = vim.fn.stdpath("data") .. "/site",
	highlight = {
		enable = true,
	},
})

-- Install your target parsers asynchronously
-- (This is a no-op if the parser is already installed)
treesitter.install({
	"bash",
	"c",
	"diff",
	"html",
	"javascript",
	"jsdoc",
	"json",
	"lua",
	"luadoc",
	"luap",
	"markdown",
	"markdown_inline",
	"printf",
	"python",
	"query",
	"regex",
	"rust",
	"toml",
	"tsx",
	"typescript",
	"vim",
	"vimdoc",
	"xml",
	"yaml",
})

-- Automatically attach tree-sitter highlighting when opening files
vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function()
		local lang = vim.treesitter.language.get_lang(vim.bo.filetype)
		if lang and vim.treesitter.language.add(lang) then
			vim.treesitter.start()
		end
	end,
})


-- LSP Stuff
require("blink.cmp").setup({
	keymap = {
		preset = 'none',
		['<C-n>'] = { 'select_next', 'fallback_to_mappings' },
		['<C-p>'] = { 'select_prev', 'fallback_to_mappings' },
		['<C-y>'] = { 'select_and_accept', 'fallback' },
		['<C-b>'] = { 'scroll_documentation_up', 'fallback' },
		['<C-f>'] = { 'scroll_documentation_down', 'fallback' },
		['<C-x>'] = { 'cancel', 'fallback' },
		['<C-space>'] = { 'show', 'fallback' },
		["<C-l>"]     = { "snippet_forward", "fallback" },
		["<C-h>"]     = { "snippet_backward", "fallback" },

		-- ['<K>'] = { 'show', 'show_documentation', 'hide_documentation' },
	},

	appearance = {
		use_nvim_cmp_as_default = true,
		nerd_font_variant = "mono",
	},

	completion = {
		list = {
			selection = {
				preselect = false,
				auto_insert = true,
			},
		},
		accept = {
			auto_brackets = {
				enabled = true,
			},
		},
		menu = {
			draw = {
				columns = {
					{
						'label',
						'label_description',
						gap = 1,
					},
					{
						'kind_icon',
						gap = 1,
						'source_name',
					},
				},
				components = {
					kind_icon = {
						text = function(ctx)
							if ctx.source_name ~= "Path" then
								return require("lspkind").symbol_map[ctx.kind] or "" .. ctx.icon_gap
							end

							local is_unknown_type = vim.tbl_contains(
								{ "link", "socket", "fifo", "char", "block", "unknown" }, ctx.item.data.type)
							local mini_icon, _ = require("mini.icons").get(
								is_unknown_type and "os" or ctx.item.data.type,
								is_unknown_type and "" or ctx.label
							)

							return (mini_icon or ctx.kind_icon) .. ctx.icon_gap
						end,

						highlight = function(ctx)
							if ctx.source_name ~= "Path" then return ctx.kind_hl end

							local is_unknown_type = vim.tbl_contains(
								{ "link", "socket", "fifo", "char", "block", "unknown" }, ctx.item.data.type)
							local mini_icon, mini_hl = require("mini.icons").get(
								is_unknown_type and "os" or ctx.item.data.type,
								is_unknown_type and "" or ctx.label
							)
							return mini_icon ~= nil and mini_hl or ctx.kind_hl
						end,
					},
				},
				treesitter = { "lsp" },
			},
		},
		ghost_text = {
			enabled = true,
			show_with_selection = true,
			show_without_selection = false,
		},
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 200,
		},

	},

	-- Enable completion sources
	sources = {
		default = { "lsp", "path", "snippets" },
	},
})


-- vim.lsp.enable("rust-analyzer")
vim.lsp.enable({
	"luals",
	"rust-analyzer",
})

vim.diagnostic.config({ virtual_text = true })
