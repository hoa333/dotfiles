return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate", -- cập nhật parser khi cần
	opts = {
		auto_install = true,
		ensure_installed = { "rust", "lua", "vim", "bash", "python", "sql" },
		highlight = {
			enable = true,
		},
	},
	config = function(_, opts)
		require("nvim-treesitter.configs").setup(opts)
	end,
}
