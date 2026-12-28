-- LSP is the "indexing" you asked for: go-to-definition, find-references and workspace symbols all
-- come from here, not from ctags. nvim 0.12 ships vim.lsp.config/enable, so nvim-lspconfig is only
-- here to provide the per-server default definitions it drops into its lsp/ directory.

-- Return the first executable found, or nil. Servers with no binary are simply never enabled,
-- which keeps a missing toolchain from producing errors on every file open.
local function first_exe(...)
	for _, candidate in ipairs({ ... }) do
		if candidate and vim.fn.executable(candidate) == 1 then
			return candidate
		end
	end
	return nil
end

return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			-- ---------------------------------------------------------------- C/C++ and CMake
			local clangd = first_exe("clangd", "/usr/bin/clangd")
			if clangd then
				vim.lsp.config("clangd", {
					cmd = {
						clangd,
						"--background-index",       -- the project-wide index; find-references needs it
						"--clang-tidy",
						"--header-insertion=never", -- stops it rewriting includes behind your back
						"--completion-style=detailed",
						"--pch-storage=memory",
						"--query-driver=/usr/bin/**/clang*," ..
						vim.env.HOME .. "/Library/Android/sdk/ndk/**/clang*",
					},
					-- compile_flags.txt counts as a root marker
					root_markers = { "compile_commands.json", "compile_flags.txt", ".clangd", ".git" },
				})
				vim.lsp.enable("clangd")
			end

			local cmake = first_exe("neocmakelsp", "cmake-language-server")
			if cmake then
				vim.lsp.enable(cmake == "neocmakelsp" and "neocmake" or "cmake")
			end

			-- ------------------------------------------------------- TypeScript
			local ts = first_exe("vtsls", "typescript-language-server")
			if ts then
				vim.lsp.enable(ts == "vtsls" and "vtsls" or "ts_ls")
			end

			-- --------------------------------------------------- Swift, Java, Kotlin, Go
			-- sourcekit-lsp lives inside Xcode rather than on PATH.
			local sourcekit = first_exe("sourcekit-lsp", vim.trim(vim.fn.system("xcrun -f sourcekit-lsp 2>/dev/null")))
			if sourcekit then
				vim.lsp.config("sourcekit", { cmd = { sourcekit } })
				vim.lsp.enable("sourcekit")
			end

			if first_exe("jdtls") then vim.lsp.enable("jdtls") end
			if first_exe("kotlin-language-server") then vim.lsp.enable("kotlin_language_server") end
			if first_exe("gopls") then vim.lsp.enable("gopls") end

			-- ------------------------------------------------------------------------- behaviour
			vim.diagnostic.config({
				severity_sort = true,
				virtual_text = { spacing = 2, prefix = "*" },
				float = { border = "rounded", source = true },
			})

			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(args)
					local buf = args.buf
					local client = vim.lsp.get_client_by_id(args.data.client_id)
					local function map(lhs, rhs, desc)
						vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
					end

					-- gd / gr / gI / gy are bound to the fzf-lua pickers in plugins/finder.lua.
					map("K", vim.lsp.buf.hover, "Hover docs")
					map("gD", vim.lsp.buf.declaration, "Declaration")
					map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
					map("<leader>ca", vim.lsp.buf.code_action, "Code action")
					map("<leader>e", vim.diagnostic.open_float, "Line diagnostics")
					map("<leader>cf", function() vim.lsp.buf.format({ async = true }) end, "Format buffer")
					-- clangd only: jump between a .h and its .cpp.
					if client and client.name == "clangd" then
						map("<leader>ch", "<cmd>ClangdSwitchSourceHeader<CR>", "Switch header/source")
					end

					-- nvim 0.12 has completion built in, so no nvim-cmp or blink here.
					if client and client:supports_method("textDocument/completion") then
						vim.lsp.completion.enable(true, client.id, buf, { autotrigger = true })
					end

					-- Inlay hints are useful in C++ but noisy everywhere else.
					if client and client:supports_method("textDocument/inlayHint") then
						if vim.tbl_contains({ "clangd" }, client.name) then
							vim.lsp.inlay_hint.enable(true, { bufnr = buf })
						end
					end
				end,
			})
		end,
	},
}
