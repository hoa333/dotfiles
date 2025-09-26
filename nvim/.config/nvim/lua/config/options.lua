vim.o.number = true
vim.o.mouse = ""
vim.o.relativenumber = true
vim.o.signcolumn = "yes"
vim.o.termguicolors = true
vim.o.wrap = false
vim.o.tabstop = 4
vim.o.swapfile = false
vim.o.winborder = "rounded"
vim.o.clipboard = "unnamedplus"
vim.o.undofile = true
vim.api.nvim_set_hl(0, "Pmenu", { bg = "NONE" })

vim.o.encoding = "utf-8"
vim.o.fileencoding = "utf-8"

vim.o.updatetime = 300
vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
})
vim.bo.commentstring = "-- %s"

vim.notify = function(msg, level, opts)
	local fidget = require("fidget")

	if msg:match("Config Change Detected") then
		opts = opts or {}
		opts.title = "⚙️ LazyVim"
		opts.timeout = 5000
	end
	fidget.notify(msg, level, opts)
end
