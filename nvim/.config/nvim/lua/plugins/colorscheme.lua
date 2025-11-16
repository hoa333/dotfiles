return {
	{
		"Shatur/neovim-ayu",
		config = function()
			vim.g.ayucolor = "dark"
			require("ayu").setup({
				overrides = {
					Normal = { bg = "None" },
					NormalFloat = { bg = "none" },
					ColorColumn = { bg = "None" },
					SignColumn = { bg = "None" },
					Folded = { bg = "None" },
					FoldColumn = { bg = "None" },
					CursorLine = { bg = "None" },
					CursorColumn = { bg = "None" },
					VertSplit = { bg = "None" },
				},
			})
			vim.cmd.colorscheme("ayu")
			vim.api.nvim_set_hl(0, "LineNr", { fg = "#5C6773", bg = "NONE" })
			vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#E6B450", bold = true })
			vim.api.nvim_set_hl(0, "Pmenu", { bg = "NONE" })
		end,
	},
}
