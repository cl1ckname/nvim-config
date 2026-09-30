local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim",
		"--branch=stable",
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	{
		"williamboman/mason.nvim",
		event = "VeryLazy",
		dependencies = {
			"williamboman/mason-lspconfig.nvim",
			"WhoIsSethDaniel/mason-tool-installer.nvim",
		},
		config = function()
			require("plugins/mason")
		end,
	},
	{
		"akinsho/bufferline.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("plugins/bufferline")
		end,
	},

	-- LSP SECTION
	{
		"ray-x/go.nvim",
		ft = "go",
		dependencies = { "ray-x/guihua.lua" },
		config = function()
			require("plugins/go")
		end,
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
			require("plugins/lsp")
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		build = ":TSUpdate",
		config = function()
			require("plugins/treesitter")
		end,
	},
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		config = function()
			require("plugins/conform")
		end,
	},

	-- cmp: Autocomplete
	{
		"hrsh7th/nvim-cmp",
		event = "InsertEnter",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-nvim-lua",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-buffer",
			"saadparwaiz1/cmp_luasnip",
		},
		config = function()
			require("plugins/cmp")
		end,
	},
	{ "onsails/lspkind-nvim" },
	{
		"L3MON4D3/LuaSnip",
		event = "InsertEnter",
		config = function()
			require("plugins/luasnip")
		end,
	},

	-- Colorschemes
	{
		"AlexvZyl/nordic.nvim",
		lazy = true,
	},
	{
		"catppuccin/nvim",
		name = "catppuccin",
		lazy = true,
	},
	{
		"rebelot/kanagawa.nvim",
		config = function()
			require("kanagawa").setup({ transparent = true })
		end,
	},

	-- File explorer
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		cmd = "Neotree",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
			"MunifTanjim/nui.nvim",
			{
				"s1n7ax/nvim-window-picker",
				version = "2.*",
				config = function()
					require("window-picker").setup({
						filter_rules = {
							include_current_win = false,
							autoselect_one = true,
							bo = {
								filetype = { "neo-tree", "neo-tree-popup", "notify" },
								buftype = { "terminal", "quickfix" },
							},
						},
					})
				end,
			},
		},
		config = function()
			require("plugins/neotree")
		end,
	},
	{
		"mikavilpas/yazi.nvim",
		version = "*",
		cmd = { "Yazi" },
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			require("plugins/yazi")
		end,
	},

	{
		"chrisgrieser/nvim-various-textobjs",
		config = function()
			require("various-textobjs").setup({ keymaps = { useDefaults = true } })
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",
		config = function()
			require("plugins/treesitter-objects")
		end,
	},

	{ "ryanoasis/vim-devicons" },
	{
		"nvim-tree/nvim-web-devicons",
		config = function()
			require("plugins/webicons-config")
		end,
	},
	-- {
	-- 	"akinsho/toggleterm.nvim",
	-- 	version = "*",
	-- 	config = function()
	-- 		require("toggleterm").setup()
	-- 	end,
	-- },
	{
		"3rd/image.nvim",
		ft = "markdown",
		config = function()
			require("image").setup({
				max_width_window_percentage = 100,
				max_height_window_percentage = 100,
				window_overlap_clear_enabled = true,
				editor_only_render_when_focused = true,
			})
		end,
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = "markdown",
		dependencies = { "nvim-tree/nvim-web-devicons", "nvim-treesitter/nvim-treesitter" },
		config = function()
			require("render-markdown").setup({})
		end,
	},
	{
		"nvim-lualine/lualine.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("plugins/lualine")
		end,
	},

	-- Tests
	{
		"nvim-neotest/neotest",
		keys = { "<leader>ts", "<leader>tS" },
		dependencies = {
			"nvim-neotest/nvim-nio",
			"nvim-lua/plenary.nvim",
			"antoinemadec/FixCursorHold.nvim",
			"nvim-treesitter/nvim-treesitter",
			"nvim-neotest/neotest-jest",
			"fredrikaverpil/neotest-golang",
		},
		config = function()
			require("plugins/neotest")
		end,
	},

	{
		"lukas-reineke/indent-blankline.nvim",
		event = "VeryLazy",
		config = function()
			require("plugins/indent")
		end,
	},
	{ "nvim-telescope/telescope.nvim", lazy = true },
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			require("plugins/gitsigns")
		end,
	},
	{ "jdhao/better-escape.vim", event = "InsertEnter" },
	{
		"nvimdev/dashboard-nvim",
		event = "VimEnter",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("plugins/dashboard")
		end,
	},
	{
		"stevearc/dressing.nvim",
		event = "VeryLazy",
		config = function()
			require("plugins/dressing")
		end,
	},
	{
		"Allaman/emoji.nvim",
		event = "InsertEnter",
		dependencies = { "nvim-cmp", "nvim-telescope/telescope.nvim", "stevearc/dressing.nvim" },
		config = function()
			require("plugins/emoji")
		end,
	},
	{ "windwp/nvim-ts-autotag", opts = {}, event = "InsertEnter" },
})
