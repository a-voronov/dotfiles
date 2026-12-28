local o = vim.opt

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

o.number = true
o.relativenumber = true
o.signcolumn = "yes"
o.cursorline = true
o.scrolloff = 8
o.wrap = false

o.expandtab = false
o.tabstop = 4
o.shiftwidth = 4
o.smartindent = true

o.ignorecase = true
o.smartcase = true
o.incsearch = true
o.hlsearch = true

o.splitright = true
o.splitbelow = true

o.undofile = true
o.swapfile = false
o.updatetime = 250
o.timeoutlen = 400

-- Terminal.app is 256-colour only; termguicolors would send 24-bit escapes it cannot render.
o.termguicolors = false

-- Must pair with a colourscheme that defines ctermfg. nvim's default sets GUI colours for most
-- groups but leaves ctermfg nil, so with termguicolors off everything renders in one grey.
-- retrobox is bundled and covers all the common syntax and @treesitter groups in 256 colours.
-- On a truecolor terminal (Ghostty/iTerm2/WezTerm) set termguicolors = true and any scheme works.
vim.cmd.colorscheme("retrobox")

o.clipboard = "unnamedplus"
o.mouse = "a"

-- Big generated files (protobuf output, bundled JS) hang treesitter and LSP. Bail out early.
vim.api.nvim_create_autocmd({ "BufReadPre" }, {
	callback = function(args)
		local ok, stats = pcall(vim.uv.fs_stat, args.match)
		if ok and stats and stats.size > 512 * 1024 then
			vim.b[args.buf].large_file = true
			vim.opt_local.foldmethod = "manual"
			vim.opt_local.undofile = false
		end
	end,
})

vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function() vim.hl.on_yank({ timeout = 150 }) end,
})
