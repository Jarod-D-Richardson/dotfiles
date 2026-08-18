vim.keymap.set('i', 'jk', '<ESC>', { nowait = true })
vim.keymap.set('i', 'jK', '<ESC>', { nowait = true })
vim.keymap.set('i', 'kj', '<ESC>', { nowait = true })
vim.keymap.set('n', '<leader>e', '<Cmd>Neotree toggle<CR>', { desc = "Toggle Neotree" })
vim.keymap.set('n', '<leader>h', '<Cmd>noh<CR>')

vim.keymap.set('n', '<leader>fm', function() require('mini.files').open() end, { desc = "Open mini.files" })

-- Buffer Keymaps
vim.keymap.set('n', 'H', '<Cmd>BufferLineCyclePrev<CR>', { desc = "Previous Buffer" })
vim.keymap.set('n', 'L', '<Cmd>BufferLineCycleNext<CR>', { desc = "Next Buffer" })
vim.keymap.set('n', '<leader>bh', '<Cmd>BufferLineMovePrev<CR>', { desc = "Move Buffer Back" })
vim.keymap.set('n', '<leader>bl', '<Cmd>BufferLineMoveNext<CR>', { desc = "Move Buffer Forwards" })
vim.keymap.set('n', '<leader>bd', '<Cmd>bd<CR>', { desc = "Delete Buffer" })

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

vim.keymap.set('n', '<leader>.', function() Snacks.scratch() end, { desc = "Open Scratch Pad" })
vim.keymap.set('n', '<leader>gr', function() Snacks.picker.lsp_references() end, { desc = "Go to LSP Resferences" })

-- Quit Neovim (save session automatically on exit)
vim.keymap.set("n", "<leader>sq", ":wa<CR> <cmd>qa<cr>", { desc = "Quit All" })

-- Restore current directory session
vim.keymap.set("n", "<leader>sr", function()
	require("persistence").load()
end, { desc = "Restore Session" })
