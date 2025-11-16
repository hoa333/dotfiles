return {
	"folke/noice.nvim",
	event = "VeryLazy",
	dependencies = {
		"MunifTanjim/nui.nvim",
		{
			"rcarriga/nvim-notify",
			opts = {
				background_colour = "#0F1419",
				render = "compact",
				stages = "fade_in_slide_out",
				timeout = 5000,
			},
		},
	},
	opts = {
		lsp = {
			override = {
				["vim.lsp.util.convert_input_to_markdown_lines"] = true,
				["vim.lsp.util.stylize_markdown"] = true,
			},
		},
		routes = {
			{
				filter = {
					event = "msg_show",
					any = {
						{ find = "%d+L, %d+B" },
						{ find = "; after #%d+" },
						{ find = "; before #%d+" },
					},
				},
				view = "mini",
			},
			{
				filter = {
					event = "notify",
					any = {
						{
							find = "No information available",
						},
						{
							find = "Nothing currently selected",
						},
					},
				},
				opts = { skip = true },
			},
		},
		presets = {
			bottom_search = true,
			command_palette = false,
			long_message_to_split = true,
			lsp_doc_border = true,
			inc_rename = true,
		},
	},
	config = function(_, opts)
		require("noice").setup(opts)
	end,
}
