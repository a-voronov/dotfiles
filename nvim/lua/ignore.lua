-- Shared ignore list for every file/grep search.
--
-- This is the single most important file in this config for your repos.
-- Without these globs a fuzzy finder walks all of it and feels broken.

local M = {}

-- Directories never worth searching.
M.dirs = {
	".git", "node_modules", "build", "out", "dist", ".gradle",
	"Pods", "DerivedData", "__pycache__", ".venv", "cached_assets", "third_party",
}

-- Asset and binary extensions.
M.exts = {
	"meta", "png", "jpg", "jpeg", "gif", "svg", "webp", "tga", "psd", "ktx", "dds",
	"glb", "gltf", "fbx", "obj", "ogg", "wav", "mp3", "mp4", "ttf", "otf",
	"zip", "gz", "tar", "bin", "so", "dylib", "a", "o", "class", "jar", "pdf",
}

-- fd arguments: used for file pickers.
function M.fd_args()
	local args = { "--type", "f", "--hidden", "--follow", "--strip-cwd-prefix" }
	for _, d in ipairs(M.dirs) do
		table.insert(args, "--exclude")
		table.insert(args, d)
	end
	for _, e in ipairs(M.exts) do
		table.insert(args, "--exclude")
		table.insert(args, "*." .. e)
	end
	return table.concat(args, " ")
end

-- ripgrep arguments: used for live grep.
function M.rg_args()
	local args = { "--column", "--line-number", "--no-heading", "--color=always", "--smart-case", "--hidden" }
	for _, d in ipairs(M.dirs) do
		table.insert(args, "--glob=!" .. d .. "/")
	end
	for _, e in ipairs(M.exts) do
		table.insert(args, "--glob=!*." .. e)
	end
	return table.concat(args, " ")
end

return M
