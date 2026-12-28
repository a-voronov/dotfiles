return {
	-- Directories as editable buffers. Renaming a file is just editing a line and :w.
	-- Lighter and less modal than a persistent tree pane, and it pairs well with fzf-lua:
	-- fzf when you know the name, oil when you are browsing.
	{
		"stevearc/oil.nvim",
		lazy = false,
		keys = {
			{ "-",          "<cmd>Oil<CR>",                desc = "Browse parent directory" },
			{ "<leader>fe", "<cmd>Oil --float<CR>",        desc = "File browser (float)" },
		},
		opts = {
			default_file_explorer = true,
			view_options = { show_hidden = true },
			-- Trailing slash matters: this hides the directory, not files named "build".
			skip_confirm_for_simple_edits = true,
		},
	},

	-- Symbol outline pane, driven by LSP or treesitter.
	{
		"stevearc/aerial.nvim",
		cmd = { "AerialToggle", "AerialNavToggle" },
		keys = {
			{ "<leader>o", "<cmd>AerialToggle!<CR>",   desc = "Toggle symbol outline" },
			{ "<leader>O", "<cmd>AerialNavToggle<CR>", desc = "Symbol navigator" },
		},
		opts = {
			backends = { "lsp", "treesitter", "markdown" },
			layout = { min_width = 30, default_direction = "right" },
			show_guides = true,
			filter_kind = false, -- show every symbol kind, not just the default subset
		},
	},

	-- Git gutter, hunk navigation and inline blame.
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			current_line_blame = true,
			current_line_blame_opts = { delay = 400, virt_text_pos = "eol" },
			on_attach = function(buf)
				local gs = require("gitsigns")
				local function map(lhs, rhs, desc)
					vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
				end
				map("]h", gs.next_hunk, "Next hunk")
				map("[h", gs.prev_hunk, "Previous hunk")
				map("<leader>hp", gs.preview_hunk, "Preview hunk")
				map("<leader>hb", function() gs.blame_line({ full = true }) end, "Blame line")
				map("<leader>hd", gs.diffthis, "Diff this file")
			end,
		},
	},

	-- Shows what a half-typed key sequence can still become.
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "helix",
			spec = {
				{ "<leader>f", group = "find" },
				{ "<leader>s", group = "symbols" },
				{ "<leader>h", group = "git hunk" },
				{ "<leader>c", group = "code" },
				{ "<leader>x", group = "diagnostics" },
			},
		},
	},
}
