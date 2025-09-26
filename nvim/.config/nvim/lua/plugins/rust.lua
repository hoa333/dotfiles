return {
	{
		"saecki/crates.nvim",
		tag = "stable",
		event = { "BufRead Cargo.toml" },
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			local crates = require("crates")

			crates.setup({
				smart_insert = true,
				insert_closing_quote = true,
				autoload = true,
				autoupdate = true,
				loading_indicator = true,
				lsp = {
					enabled = true,
					actions = true,
					completion = false,
					hover = true,
				},
				popup = {
					autofocus = true,
					border = "rounded",
					show_version_date = false,
					show_dependency_version = true,
				},
			})

			-- local opts = { silent = true }

			-- vim.keymap.set({ "n", "v" }, "<leader>cu", crates.update_crate, opts)
			-- vim.keymap.set({ "n", "v" }, "<leader>cU", crates.upgrade_crate, opts)
			-- vim.keymap.set({ "n", "v" }, "<leader>cA", crates.upgrade_all_crates, opts)
			--
			-- vim.keymap.set("n", "<leader>cv", crates.show_versions_popup, opts)
			-- vim.keymap.set("n", "<leader>cf", crates.show_features_popup, opts)
			-- vim.keymap.set("n", "<leader>cd", crates.show_dependencies_popup, opts)
			-- vim.keymap.set("n", "K", function()
			-- 	if vim.fn.expand("%:t") == "Cargo.toml" and crates.popup_available() then
			-- 		crates.show_popup()
			-- 	else
			-- 		vim.lsp.buf.hover()
			-- 	end
			-- end, opts)
			--
			-- vim.keymap.set("n", "<leader>cH", crates.open_homepage, opts)
			-- vim.keymap.set("n", "<leader>cR", crates.open_repository, opts)
			-- vim.keymap.set("n", "<leader>cD", crates.open_documentation, opts)
			-- vim.keymap.set("n", "<leader>cC", crates.open_crates_io, opts)
			-- vim.keymap.set("n", "<leader>cL", crates.open_lib_rs, opts)
			--
			-- vim.keymap.set("n", "<leader>ct", crates.toggle, opts)
			-- vim.keymap.set("n", "<leader>cr", crates.reload, opts)
			-- vim.keymap.set("n", "<leader>cx", crates.expand_plain_crate_to_inline_table, opts)
			-- vim.keymap.set("n", "<leader>cX", crates.extract_crate_into_table, opts)
		end,
	},
}
