# nvim config

Leader is `<Space>`. Press it and wait — which-key lists what is available.

## Navigation and search

| key | does |
|---|---|
| `<leader><leader>` | find files |
| `<leader>fg` | grep the project (live) |
| `<leader>fw` | grep word under cursor (works in visual mode too) |
| `<leader>fb` / `<leader>fo` | buffers / recent files |
| `<leader>fG` | git-tracked files only |
| `<leader>fr` | reopen the last picker where you left it |
| `<leader>fc` | commits touching the current file |

## Symbols — the IDE part

| key | does |
|---|---|
| `gd` / `gr` | definitions / references |
| `gI` / `gy` | implementations / type definitions |
| `<leader>ss` | symbols in this file |
| `<leader>sS` | symbols across the project |
| `<leader>o` | toggle outline pane |
| `K` | hover docs |
| `<leader>rn` / `<leader>ca` | rename / code action |
| `<leader>ch` | switch header <-> source (C/C++ only) |

## Moving by structure

`]f` / `[f` next/previous function, `]c` / `[c` next/previous class.
`af` / `if` select a function, `ac` / `ic` a class, `aa` / `ia` a parameter.
`<CR>` grows the selection by syntax node, `<BS>` shrinks it.

## Files and git

`-` opens the parent directory as an editable buffer — rename files by editing lines, then `:w`.
`<leader>fe` does the same in a floating window.
`]h` / `[h` next/previous hunk, `<leader>hp` preview, `<leader>hb` full blame for the line.

## Layout

```
init.lua              options, keymaps, lazy.nvim bootstrap
lua/options.lua       editor settings
lua/keymaps.lua       non-plugin mappings
lua/ignore.lua        shared asset ignore globs  <- read this one first
lua/plugins/          finder, lsp, treesitter, editor
```

`lua/ignore.lua` matters most. Those globs are what keeps searching fast.
Add new asset extensions there and both the file picker and grep pick it up.

## External dependency: XDG_RUNTIME_DIR

`~/.zshrc` sets `XDG_RUNTIME_DIR=$HOME/.run`. **This config needs it.**

macOS never sets that variable, so nvim falls back to `$TMPDIR/nvim.$USER/<random>` — 82 characters here,
because macOS `/var/folders/...` is 48 and the username can be long.
Any socket created under it might overflow the ~103 char unix socket path limit.
fzf-lua opens one at startup, so without the variable it fails to load,
reporting the misleading `loop or previous error loading module`.

If fzf-lua ever breaks that way again on a new machine or a different shell, check this first:

```sh
echo $XDG_RUNTIME_DIR                       # should be short, not /var/folders/...
nvim --headless -c 'lua print(#vim.fn.stdpath("run"))' -c qa   # want ~33, not 82
```

## Language servers

Working: **clangd** (C/C++), **neocmakelsp** (CMake), **vtsls** (TS/React), **sourcekit** (Swift).

Not installed yet: `jdtls` (Java), `kotlin-language-server` (Kotlin), `gopls` (needs a Go toolchain first).
`lua/plugins/lsp.lua` already has the wiring; each server activates on its own once the binary is on PATH.
