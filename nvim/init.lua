vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.shiftwidth = 2
vim.opt.smarttab = true
vim.opt.swapfile = false
vim.g.mapleader = " "
vim.o.winborder = "rounded"

vim.keymap.set('n', '<leader>o', ':update<CR> :source<CR>')
vim.keymap.set('n', '<leader>w', ':write<CR>')

vim.pack.add({
	{ src = "https://github.com/ellisonleao/gruvbox.nvim" },   -- gruvbox theme
	{ src = "https://github.com/echasnovski/mini.pick" },      -- telescope
	{ src = "https://github.com/stevearc/oil.nvim" },	   -- file explorer
	{ src = "https://github.com/neovim/nvim-lspconfig" },      -- :help lspconfig-all
	{ src = 'https://github.com/nvim-lualine/lualine.nvim' },  -- lualine
	{ src = 'https://github.com/nvim-tree/nvim-web-devicons' }, -- optional, displays icons
})

require "mini.pick".setup()
require "oil".setup()
require "lualine".setup {
	options = { theme = 'gruvbox' }
}

vim.keymap.set('n', '<leader>ff', ":Pick files<CR>")
vim.keymap.set('n', '<leader>fb', ":Pick buffers<CR>")
vim.keymap.set('n', '<leader>cd', ":Oil<CR>")
vim.lsp.enable({ "lua_ls", "nil_ls", "clangd" })
vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			workspace = { library = vim.api.nvim_get_runtime_file("", true), }
		}
	}
})
vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format)

vim.cmd("colorscheme gruvbox")
