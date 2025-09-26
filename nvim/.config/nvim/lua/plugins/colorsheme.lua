return {
	{
		"projekt0n/github-nvim-theme",
		name = "github-theme",
		opts = {
			options = {
				transparent = true,
			},
		},
		config = function(_, opts)
			require("github-theme").setup(opts)
			vim.cmd("colorscheme github_dark_high_contrast")
		end,
	},
	-- {
	-- 	"craftzdog/solarized-osaka.nvim",
	-- 	lazy = false,
	-- 	priority = 1000,
	-- 	config = function()
	-- 		require("solarized-osaka").setup()
	-- 		vim.cmd("colorscheme solarized-osaka")
	-- 	end,
	-- },
}
