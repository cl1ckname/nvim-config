require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		go = { "goimports", "gofumpt" },
		javascript = { "prettier" },
		javascriptreact = { "prettier" },
		typescript = { "prettier" },
		typescriptreact = { "prettier" },
		css = { "prettier" },
		html = { "prettier" },
		json = { "prettier" },
		yaml = { "prettier" },
		markdown = { "prettier" },
		graphql = { "prettier" },
		scss = { "prettier" },
		less = { "prettier" },
		sql = { "sqlfluff" },
		c = { "clang-format" },
		cpp = { "clang-format" },
	},
	formatters = {
		-- Свой .clang-format проекта в приоритете, иначе стиль из конфига nvim
		["clang-format"] = {
			args = function(_, ctx)
				local style = "file"
				if not vim.fs.find(".clang-format", { upward = true, path = ctx.dirname })[1] then
					style = "file:" .. vim.fn.stdpath("config") .. "/clang-format"
				end
				return { "--style=" .. style, "-assume-filename", "$FILENAME" }
			end,
		},
	},
	format_on_save = {
		timeout_ms = 500,
		lsp_format = "fallback",
	},
})
