-- Setup lazy plugin manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

local plugins = {
	-- Catppuccin Theme
	{ "catppuccin/nvim", name = "catppuccin", priority = 1000 },

	-- Telescope
	{
		"nvim-telescope/telescope.nvim",
		tag = "0.1.5",
		dependencies = { "nvim-lua/plenary.nvim" },
	},

	-- Treesitter
	{ "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },

	-- Neo-Tree
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
			"MunifTanjim/nui.nvim",
		},
	},

	-- Lualine
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
	},
}

local opts = {}

require("lazy").setup(plugins, opts)

-- Treesitter Config
require("nvim-treesitter.configs").setup({
	ensure_installed = { "html", "css", "javascript", "python", "go", "bash", "lua", "vim" },
})

-- Lualine Config
require("lualine").setup({
	options = { theme = "palenight" },
})

-- Theme Config
require("catppuccin").setup({
	flavour = "mocha",
	transparent_background = true,
	highlight = { enable = true },
})

vim.cmd.colorscheme("catppuccin")
