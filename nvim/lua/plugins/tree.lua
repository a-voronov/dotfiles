-- Persistent sidebar file tree -- the VSCode explorer equivalent.
--
-- oil.nvim stays for quick inline edits (`-` to browse the parent dir as a buffer). The two do
-- different jobs: neo-tree is for keeping project structure visible while you work, oil is for
-- renaming and shuffling files without leaving the buffer you are in.

return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	cmd = "Neotree",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"nvim-tree/nvim-web-devicons",
	},
	keys = {
		{ "<leader>n", "<cmd>Neotree toggle<CR>",            desc = "Toggle file tree" },
		{ "<leader>N", "<cmd>Neotree reveal<CR>",            desc = "Reveal current file in tree" },
		{ "<leader>gs", "<cmd>Neotree float git_status<CR>", desc = "Git status tree" },
	},
	opts = {
		close_if_last_window = true,
		popup_border_style = "rounded",
		enable_git_status = true,
		enable_diagnostics = true,
		filesystem = {
			-- Follow the buffer you are editing, like VSCode's "reveal active file".
			follow_current_file = { enabled = true, leave_dirs_open = true },
			-- Let neo-tree handle `:edit <dir>`; oil is bound to `-` explicitly and still wins there.
			hijack_netrw_behavior = "open_default",
			use_libuv_file_watcher = true,
			filtered_items = {
				visible = false,
				hide_dotfiles = false,
				hide_gitignored = true,
				-- See lua/ignore.lua for the reasoning.
				hide_by_name = {
					"node_modules", ".git", ".gradle", "Pods",
					"DerivedData", "__pycache__", ".venv", "cached_assets",
				},
				hide_by_pattern = { "*.meta", "*.png", "*.jpg", "*.glb", "*.ogg" },
			},
		},
		window = {
			width = 34,
			mappings = {
				["<space>"] = "none", -- keep Space as leader inside the tree
				["l"] = "open",
				["h"] = "close_node",
				["v"] = "open_vsplit",
				["s"] = "open_split",
				["t"] = "open_tabnew",
				["a"] = { "add", config = { show_path = "relative" } },
				["Y"] = "copy_to_clipboard",
				["H"] = "toggle_hidden",
			},
		},
		default_component_configs = {
			indent = { with_expanders = true },
			git_status = {
				symbols = {
					added = "+", modified = "~", deleted = "-", renamed = "→",
					untracked = "?", ignored = "i", staged = "S", conflict = "!",
				},
			},
		},
	},
}
