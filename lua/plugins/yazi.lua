require("yazi").setup({
	-- neo-tree уже перехватывает открытие директорий (hijack_netrw_behavior)
	open_for_directories = false,
	keymaps = {
		show_help = "<f1>",
	},
	hooks = {
		-- <C-b> внутри yazi закрывает его (открытие висит на том же бинде)
		yazi_opened = function(_, buffer)
			vim.keymap.set("t", "<C-b>", function()
				vim.api.nvim_chan_send(vim.bo[buffer].channel, "q")
			end, { buffer = buffer })
		end,
	},
})
