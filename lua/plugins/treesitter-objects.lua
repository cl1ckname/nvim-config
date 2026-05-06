-- nvim-treesitter-textobjects main branch API (nvim 0.12+)
local ts_to = require("nvim-treesitter-textobjects")

ts_to.setup({
	select = {
		lookahead = true,
		selection_modes = {
			["@parameter.outer"] = "v",
			["@function.outer"] = "V",
			["@class.outer"] = "<c-v>",
		},
		include_surrounding_whitespace = true,
	},
	move = {
		set_jumps = true,
	},
})

local select = require("nvim-treesitter-textobjects.select")
local move = require("nvim-treesitter-textobjects.move")

-- Select
vim.keymap.set({ "x", "o" }, "af", function() select.select_textobject("@function.outer", "textobjects") end)
vim.keymap.set({ "x", "o" }, "if", function() select.select_textobject("@function.inner", "textobjects") end)
vim.keymap.set({ "x", "o" }, "ac", function() select.select_textobject("@class.outer", "textobjects") end)
vim.keymap.set({ "x", "o" }, "ic", function() select.select_textobject("@class.inner", "textobjects") end)
vim.keymap.set({ "x", "o" }, "ia", function() select.select_textobject("@parameter.inner", "textobjects") end)
vim.keymap.set({ "x", "o" }, "as", function() select.select_textobject("@local.scope", "locals") end)

-- Move
vim.keymap.set("n", "]a", function() move.goto_next_start("@parameter.inner", "textobjects") end)
vim.keymap.set("n", "]m", function() move.goto_next_start("@function.outer", "textobjects") end)
vim.keymap.set("n", "]]", function() move.goto_next_start("@class.outer", "textobjects") end)
vim.keymap.set("n", "]o", function() move.goto_next_start("@loop.outer", "textobjects") end)
vim.keymap.set("n", "]s", function() move.goto_next_start("@local.scope", "locals") end)
vim.keymap.set("n", "]M", function() move.goto_next_end("@function.outer", "textobjects") end)
vim.keymap.set("n", "][", function() move.goto_next_end("@class.outer", "textobjects") end)
vim.keymap.set("n", "]C", function() move.goto_next_start("@conditional.outer", "textobjects") end)

vim.keymap.set("n", "[m", function() move.goto_previous_start("@function.outer", "textobjects") end)
vim.keymap.set("n", "[[", function() move.goto_previous_start("@class.outer", "textobjects") end)
vim.keymap.set("n", "[M", function() move.goto_previous_end("@function.outer", "textobjects") end)
vim.keymap.set("n", "[]", function() move.goto_previous_end("@class.outer", "textobjects") end)
vim.keymap.set("n", "[C", function() move.goto_previous_start("@conditional.outer", "textobjects") end)
