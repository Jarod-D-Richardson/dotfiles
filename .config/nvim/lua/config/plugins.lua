-- which-key config
local wk = require("which-key")

wk.setup({
	preset = "helix"
})

wk.add({
	{ "<leader>s", group = "session" },
	{ "<leader>u", group = "user interface" },
	{ "<leader>w", group = "window" },
})



--------------------------------------------------------------
--------------------------------------------------------------
-----                   snacks.nvim                      -----
--------------------------------------------------------------
--------------------------------------------------------------

vim.cmd.packadd("snacks.nvim")
_G.Snacks = require('snacks')


local border = "solid"

Snacks.setup({
	styles = {
		float = {
			border = border
		},
		picker = {
			border = border
		},
		picker_input = {
			border = border
		},
		picker_preview = {
			border = border
		},
	},
	input = {
		enabled = true,
		icon = " ",
		icon_hl = "SnacksInputIcon",
		icon_pos = "left",
		prompt_pos = "title",
		win = { style = "input" },
		expand = true,
	},
	lazygit = {
		enabled = true,
		-- Snacks automatically generates a theme matching your current Neovim colorscheme
		configure = true,
	},
	notifier = {
		enabled = true,
	},
	indent = {
		enabled = true,
		priority = 200,

		-- Character(s) used for normal indent guides
		char = "│",

		-- Highlight blank lines with indent guides
		blank = {
			char = " ",
			hl = "SnacksIndentBlank",
		},

		-- Active scope detection (highlights the code block your cursor is currently in)
		scope = {
			enabled = true,
		},

		-- Shows a horizontal/corner connector for the current scope (like chunk borders)
		chunk = {
			enabled = false, -- set to true to draw corners around the active scope
			only_current = false,
			priority = 200,
			hl = "SnacksIndentChunk",
			char = {
				corner_top = "┌",
				corner_bottom = "└",
				horizontal = "─",
				vertical = "│",
				arrow = ">",
			},
		},

		-- Smooth animation when indent guides change or move
		animate = {
			enabled = false,
		},

		-- Filter which filetypes or buftypes show indent guides
		filter = function(buf)
			return vim.g.snacks_indent ~= false
				and vim.b[buf].snacks_indent ~= false
				and vim.bo[buf].buftype == ""
		end,
	},
	statuscolumn = {
		-- your statuscolumn configuration comes here
		-- or leave it empty to use the default settings
		-- refer to the configuration section below
		left = { "mark", "sign" }, -- priority of signs on the left (high to low)
		right = { "fold", "git" }, -- priority of signs on the right (high to low)
		folds = {
			open = false,    -- show open fold icons
			git_hl = false,  -- use Git Signs hl for fold icons
		},
		git = {
			-- patterns to match Git signs
			patterns = { "GitSign", "MiniDiffSign" },
		},
		refresh = 50, -- refresh at most every 50ms
	},
	picker = {
		enabled = true,
		layout = {
			preset = "default",
		},
		sources = {
			files = {
				hidden = true,
				ignored = false,
			},
		},
	},
})


vim.api.nvim_set_hl(0, "SnacksIndent", { fg = "#3b4261" })
vim.api.nvim_set_hl(0, "SnacksIndentScope", { fg = "#7aa2f7" })

-- Initialize persistence.nvim
require("persistence").setup({
	-- Directory where session files are saved
	dir = vim.fn.stdpath("state") .. "/sessions/",
	options = { "buffers", "curdir", "tabpages", "winsize", "help", "globals" },
})

-- file explorer
require('neo-tree').setup({})
require('mini.pairs').setup()
require('mini.files').setup()
require("bufferline").setup {}
require('gitsigns').setup {}

require('lualine').setup {
	options = {
		icons_enabled = true,
		theme = 'auto',
		component_separators = { left = '', right = '' },
		section_separators = { left = '', right = '' },
		disabled_filetypes = {
			statusline = {},
			winbar = {},
		},
		ignore_focus = {},
		always_divide_middle = true,
		always_show_tabline = true,
		globalstatus = false,
		refresh = {
			statusline = 1000,
			tabline = 1000,
			winbar = 1000,
			refresh_time = 16, -- ~60fps
			events = {
				'WinEnter',
				'BufEnter',
				'BufWritePost',
				'SessionLoadPost',
				'FileChangedShellPost',
				'VimResized',
				'Filetype',
				'CursorMoved',
				'CursorMovedI',
				'ModeChanged',
			},
		}
	},
	sections = {
		lualine_a = { 'mode' },
		lualine_b = { 'branch', 'diff' },
		lualine_c = { 'filename' },
		lualine_x = { 'diagnostics', 'filetype' },
		lualine_y = { 'lsp_status' },
		lualine_z = { 'location' }
	},
	inactive_sections = {
		lualine_a = {},
		lualine_b = {},
		lualine_c = { 'filename' },
		lualine_x = { 'location' },
		lualine_y = {},
		lualine_z = {}
	},
	tabline = {},
	winbar = {},
	inactive_winbar = {},
	extensions = {}
}

require('todo-comments').setup {}
require('trouble').setup {}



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
