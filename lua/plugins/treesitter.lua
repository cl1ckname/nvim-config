-- nvim-treesitter main branch API (nvim 0.12+)
-- Highlighting, folding, indentation are now native Neovim features

-- Install parsers not bundled with nvim 0.12
-- (c, lua, markdown, markdown_inline, query, vim, vimdoc are bundled)
require("nvim-treesitter").install({
	"tsx",
	"typescript",
	"go",
	"gomod",
	"gosum",
	"javascript",
	"toml",
	"json",
	"yaml",
	"sql",
	"rust",
	"css",
	"html",
})

-- Register go parser for gof filetype
require("vim.treesitter.language").register("go", "gof")

-- Enable treesitter highlighting for all filetypes where a parser exists
vim.api.nvim_create_autocmd("FileType", {
	callback = function()
		pcall(vim.treesitter.start)
	end,
})

-- .abi files use json parser
vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
	pattern = "*.abi",
	callback = function(args)
		vim.treesitter.start(args.buf, "json")
	end,
})
