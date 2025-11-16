local keymap = vim.keymap.set

keymap({ "n", "v" }, "<leader>", "<nop>")
keymap("n", "<Esc>", "<cmd>:nohlsearch<CR>")
keymap("n", "<leader>so", ":update<CR> :source<CR>")

keymap("n", "<leader>q", "<cmd>:q<CR>")
keymap("n", "<leader>w", "<cmd>:wa<CR>")
keymap("n", "<leader>rn", function()
	return ":IncRename " .. vim.fn.expand("<cword>")
end, { expr = true })
