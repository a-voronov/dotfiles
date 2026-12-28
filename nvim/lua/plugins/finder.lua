-- fzf-lua rather than Telescope: it delegates matching to the fzf binary.
-- Telescope's Lua sorter noticeably drags at scale.

return {
	"ibhagwan/fzf-lua",
	cmd = "FzfLua",
	-- Requires XDG_RUNTIME_DIR to be set (see ~/.zshrc). Without it macOS leaves stdpath("run") at
	-- 82 chars and fzf-lua's startup socket overflows the unix socket path limit, so it fails to
	-- load with a misleading "loop or previous error loading module" message.
	keys = {
		-- Files and text.
		{ "<leader><leader>", "<cmd>FzfLua files<CR>",        desc = "Find files" },
		{ "<leader>fg",       "<cmd>FzfLua live_grep<CR>",    desc = "Grep project" },
		{ "<leader>fw",       "<cmd>FzfLua grep_cword<CR>",   desc = "Grep word under cursor" },
		{ "<leader>fw",       "<cmd>FzfLua grep_visual<CR>",  desc = "Grep selection", mode = "v" },
		{ "<leader>fb",       "<cmd>FzfLua buffers<CR>",      desc = "Buffers" },
		{ "<leader>fo",       "<cmd>FzfLua oldfiles<CR>",     desc = "Recent files" },
		{ "<leader>fh",       "<cmd>FzfLua helptags<CR>",     desc = "Help" },
		{ "<leader>fr",       "<cmd>FzfLua resume<CR>",       desc = "Resume last picker" },
		{ "<leader>fG",       "<cmd>FzfLua git_files<CR>",    desc = "Git-tracked files" },
		{ "<leader>fc",       "<cmd>FzfLua git_bcommits<CR>", desc = "Commits for this file" },

		-- Symbol navigation. These are the ones that make it feel like an IDE.
		{ "<leader>ss",       "<cmd>FzfLua lsp_document_symbols<CR>",           desc = "Symbols in file" },
		{ "<leader>sS",       "<cmd>FzfLua lsp_live_workspace_symbols<CR>",     desc = "Symbols in project" },
		{ "gr",               "<cmd>FzfLua lsp_references<CR>",                 desc = "References" },
		{ "gd",               "<cmd>FzfLua lsp_definitions<CR>",                desc = "Definitions" },
		{ "gI",               "<cmd>FzfLua lsp_implementations<CR>",            desc = "Implementations" },
		{ "gy",               "<cmd>FzfLua lsp_typedefs<CR>",                   desc = "Type definitions" },
		{ "<leader>xx",       "<cmd>FzfLua diagnostics_workspace<CR>",          desc = "Diagnostics" },
	},
	opts = function()
		local ignore = require("ignore")
		return {
			"default-title",
			winopts = { height = 0.85, width = 0.85, preview = { layout = "vertical", vertical = "down:45%" } },
			files = {
				fd_opts = ignore.fd_args(),
				-- Ripgrep fallback when fd is not installed.
				rg_opts = "--files --hidden --follow " .. ignore.rg_args():gsub("%-%-column ", ""),
			},
			grep = { rg_opts = ignore.rg_args() },
			-- Jump straight there when a symbol has exactly one definition.
			lsp = { jump1 = true, includeDeclaration = false },
		}
	end,
}
