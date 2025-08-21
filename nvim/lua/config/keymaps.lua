local map = vim.keymap.set

-- Example: Quick save
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })

-- Example: Better terminal navigation
map("t", "<C-h>", "<cmd>wincmd h<cr>", { desc = "Go to left window" })
map("t", "<C-j>", "<cmd>wincmd j<cr>", { desc = "Go to lower window" })
map("t", "<C-l>", "<cmd>wincmd l<cr>", { desc = "Go to right window" })
map("t", "<C-k>", "<cmd>wincmd k<cr>", { desc = "Go to upper window" })
