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


