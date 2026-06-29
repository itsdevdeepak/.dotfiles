vim.g.mapleader = " "

local map = vim.api.nvim_set_keymap
local opts = { noremap = true, silent = true }

-- Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", opts)
map("n", "<leader>fg", "<Cmd>Telescope live_grep<cr>", opts)
map("n", "<C-b>", ":Neotree filesystem toggle<cr>", opts)
