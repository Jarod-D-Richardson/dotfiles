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
	"https://github.com/nvim-tree/nvim-web-devicons",

	-- LSP stuff
	{ src = 'https://github.com/neovim/nvim-lspconfig' }, -- lsp nvim-lspconfig
	{
		src = 'https://github.com/saghen/blink.cmp',   -- completions
		version = "v1",
	},

	{ src = 'https://github.com/nvim-lua/plenary.nvim' },  -- used by other plugins
	{ src = 'https://github.com/nvim-mini/mini.icons' },   -- icons
	{ src = 'https://github.com/onsails/lspkind.nvim' },   -- lsp icons
	{ src = 'https://github.com/nvim-mini/mini.pairs' },   -- icons
	{ src = 'https://github.com/folke/snacks.nvim' },      -- QOL plugins
	{ src = 'https://github.com/folke/persistence.nvim' }, -- session management
	{ src = 'https://github.com/folke/which-key.nvim' },   -- which key
	{ src = 'https://github.com/lewis6991/gitsigns.nvim' }, -- gitsigns
	{ src = 'https://github.com/nvim-lualine/lualine.nvim' }, -- lualine
	{ src = 'https://github.com/folke/todo-comments.nvim' }, -- lualine
	{ src = 'https://github.com/folke/trouble.nvim' },
})
