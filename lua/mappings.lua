require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- FZF Keybindings
map("n", "<leader>ff", "<cmd>Files<CR>", { desc = "FZF Find files" })
map("n", "<leader>fw", "<cmd>Rg<CR>", { desc = "FZF Live grep (find words)" })
map("n", "<leader>fb", "<cmd>Buffers<CR>", { desc = "FZF Find open buffers" })
map("n", "<leader>fz", "<cmd>BLines<CR>", { desc = "FZF Search current buffer" })
map("n", "<leader>fh", "<cmd>History<CR>", { desc = "FZF Recent files history" })
map("n", "<leader>fc", "<cmd>History:<CR>", { desc = "FZF Command history" })
