
-- which-key config
local wk = require("which-key")

wk.setup({
	preset = "helix"
})

wk.add({
	{ "<leader>s", group="session"},
	{ "<leader>u", group="user interface"},
})



vim.cmd.packadd("snacks.nvim")
_G.Snacks = require('snacks')

Snacks.setup({
	input = {enabled = true },
})

-- Initialize persistence.nvim
require("persistence").setup({
	-- Directory where session files are saved
	dir = vim.fn.stdpath("state") .. "/sessions/",
	options = { "buffers", "curdir", "tabpages", "winsize", "help", "globals" },
})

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


