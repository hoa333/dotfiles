local keymap = vim.keymap.set

keymap({ "n", "v" }, "<leader>", "<nop>")
keymap("n", "<leader>so", ":update<CR> :source<CR>")

keymap("n", "<leader>q", "<cmd>:q<CR>")
keymap("n", "<leader>w", "<cmd>:wa<CR>")
