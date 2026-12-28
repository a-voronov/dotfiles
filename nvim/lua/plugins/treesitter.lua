-- Treesitter gives structural syntax: correct highlighting, 
-- plus function/class motions that let you move through unfamiliar code by shape rather than by line.

return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "master",
		build = ":TSUpdate",
		event = { "BufReadPost", "BufNewFile" },
		config = function(_, opts)
			-- Drop the dead --no-bindings flag; see the note at the top of this file.
			require("nvim-treesitter.install").ts_generate_args =
				{ "generate", "--abi", tostring(vim.treesitter.language_version) }
			require("nvim-treesitter.configs").setup(opts)
		end,
		opts = {
			ensure_installed = {
				"c", "cpp", "cmake", "make",
				"typescript", "tsx", "javascript", "css", "scss", "html",
				"swift", "java", "kotlin", "go",
				"lua", "vim", "vimdoc", "bash", "python", "json", "yaml", "toml", "xml",
				"markdown", "markdown_inline", "gitcommit", "diff", "proto", "groovy",
			},
			auto_install = false,
			highlight = {
				enable = true,
				-- Skip the generated and minified files.
				disable = function(_, buf) return vim.b[buf].large_file == true end,
			},
			indent = { enable = true },
			incremental_selection = {
				enable = true,
				keymaps = {
					init_selection = "<CR>",
					node_incremental = "<CR>",
					node_decremental = "<BS>",
				},
			},
		},
	},
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "master",
		event = { "BufReadPost", "BufNewFile" },
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		main = "nvim-treesitter.configs",
		opts = {
			textobjects = {
				select = {
					enable = true,
					lookahead = true,
					keymaps = {
						["af"] = "@function.outer", ["if"] = "@function.inner",
						["ac"] = "@class.outer",    ["ic"] = "@class.inner",
						["aa"] = "@parameter.outer",["ia"] = "@parameter.inner",
					},
				},
				move = {
					enable = true,
					set_jumps = true,
					goto_next_start = { ["]f"] = "@function.outer", ["]c"] = "@class.outer" },
					goto_previous_start = { ["[f"] = "@function.outer", ["[c"] = "@class.outer" },
				},
			},
		},
	},
}
