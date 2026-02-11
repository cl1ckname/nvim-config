-- Neovim 0.11+ native LSP configuration (pure native API, no lspconfig)
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

local on_attach = function(client, bufnr)
	local function buf_set_keymap(...)
		vim.api.nvim_buf_set_keymap(bufnr, ...)
	end

	-- Mappings.
	local opts = { noremap = true, silent = true }
	buf_set_keymap("n", "gD", "<Cmd>lua vim.lsp.buf.declaration()<CR>", opts)
	buf_set_keymap("n", "gd", "<Cmd>Glance definitions<CR>", opts)
	buf_set_keymap("n", "ga", "<Cmd>lua vim.lsp.buf.code_action()<CR>", opts)
	buf_set_keymap("n", "<space>rr", "<Cmd>lua vim.lsp.buf.rename()<CR>", opts)
	buf_set_keymap("n", "K", vim.lsp.buf.hover, opts)
	buf_set_keymap("n", "gi", "<cmd>Glance implementations<CR>", opts)
	buf_set_keymap("n", "<C-k>", "<cmd>lua vim.lsp.buf.signature_help()<CR>", opts)
	buf_set_keymap("n", "<space>wa", "<cmd>lua vim.lsp.buf.add_workspace_folder()<CR>", opts)
	buf_set_keymap("n", "<space>wr", "<cmd>lua vim.lsp.buf.remove_workspace_folder()<CR>", opts)
	buf_set_keymap("n", "<space>wl", "<cmd>lua print(vim.inspect(vim.lsp.buf.list_workspace_folders()))<CR>", opts)
	buf_set_keymap("n", "<space>D", "<cmd>lua vim.lsp.buf.type_definition()<CR>", opts)
	buf_set_keymap("n", "<space>rn", "<cmd>lua vim.lsp.buf.rename()<CR>", opts)
	buf_set_keymap("n", "gr", "<cmd>Glance references<CR>", opts)
	buf_set_keymap("n", "<space>e", "<cmd>lua vim.diagnostic.open_float()<CR>", opts)
	buf_set_keymap("n", "[k", "<cmd>lua vim.diagnostic.goto_prev()<CR>", opts)
	buf_set_keymap("n", "]k", "<cmd>lua vim.diagnostic.goto_next()<CR>", opts)
	buf_set_keymap("n", "<space>q", "<cmd>lua vim.diagnostic.setloclist()<CR>", opts)
	buf_set_keymap("n", "<leader>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>", opts)
	buf_set_keymap("i", "<leader>ca", "<cmd>lua vim.lsp.buf.code_action()<CR>", opts)

	-- Set some keybinds conditional on server capabilities
	buf_set_keymap("n", "ff", "<cmd>lua vim.lsp.buf.format()<CR>", opts)
	-- buf_set_keymap("n", "ff", "<cmd>lua vim.lsp.buf.range_formatting()<CR>", opts)
end

-- Global LSP configuration
vim.lsp.config("*", {
	on_attach = on_attach,
	capabilities = capabilities,
})

-- yamlls
vim.lsp.config("yamlls", {
	cmd = { "yaml-language-server", "--stdio" },
	filetypes = { "yaml", "yaml.docker-compose", "yaml.gitlab", "yml" },
	root_markers = { ".git" },
	on_attach = function(client, bufnr)
		client.server_capabilities.documentFormattingProvider = true
		on_attach(client, bufnr)
	end,
	settings = {
		yaml = {
			format = {
				enable = true,
			},
			schemaStore = {
				enable = true,
			},
		},
	},
})

-- buf_ls
vim.lsp.config("buf_ls", {
	cmd = { "buf-language-server" },
	filetypes = { "proto" },
	root_markers = { "buf.yaml", "buf.work.yaml", ".git" },
})

-- gopls
vim.lsp.config("gopls", {
	cmd = { "gopls" },
	filetypes = { "go", "gomod", "gosum", "gotmpl" },
	root_markers = { "go.mod", "go.work", ".git" },
	settings = {
		gopls = {
			experimentalPostfixCompletions = true,
			analyses = {
				unusedparams = true,
				shadow = true,
				nilness = true,
				unusedwrite = true,
				useany = true,
			},
			codelenses = {
				gc_details = false,
				generate = true,
				regenerate_cgo = true,
				run_govulncheck = true,
				test = true,
				tidy = true,
				upgrade_dependency = true,
				vendor = true,
			},
			staticcheck = true,
			semanticTokens = true,
			["ui.inlayhint.hints"] = {
				compositeLiteralFields = true,
				constantValues = true,
				parameterNames = true,
				functionTypeParameters = true,
				compositeLiteralTypes = true,
				assignVariableTypes = true,
			},
			directoryFilters = { "-.git", "-.vscode", "-.idea", "-.vscode-test", "-node_modules" },
			-- usePlaceholders = true,
		},
	},
})

-- lua_ls
vim.lsp.config("lua_ls", {
	cmd = { "lua-language-server" },
	filetypes = { "lua" },
	root_markers = { ".luarc.json", ".luarc.jsonc", ".git" },
	on_init = function(client)
		if client.workspace_folders then
			local path = client.workspace_folders[1].name
			if vim.loop.fs_stat(path .. "/.luarc.json") or vim.loop.fs_stat(path .. "/.luarc.jsonc") then
				return
			end
		end

		client.config.settings.Lua = vim.tbl_deep_extend("force", client.config.settings.Lua, {
			runtime = {
				-- Tell the language server which version of Lua you're using
				-- (most likely LuaJIT in the case of Neovim)
				version = "LuaJIT",
			},
			diagnostic = {
				globals = { "vim", "cmp" },
			},
			-- Make the server aware of Neovim runtime files
			workspace = {
				checkThirdParty = false,
				library = {
					vim.env.VIMRUNTIME,
					-- Depending on the usage, you might want to add additional paths here.
					-- "${3rd}/luv/library"
					-- "${3rd}/busted/library",
				},
				-- or pull in all of 'runtimepath'. NOTE: this is a lot slower
				-- library = vim.api.nvim_get_runtime_file("", true)
			},
		})
	end,
	settings = {
		Lua = {},
	},
})

-- sqlls
vim.lsp.config("sqlls", {
	cmd = { "sql-language-server", "up", "--method", "stdio" },
	filetypes = { "sql" },
	root_markers = { ".git" },
})

-- solidity_ls_nomicfoundation
vim.lsp.config("solidity_ls_nomicfoundation", {
	cmd = { "solidity-ls", "--stdio" },
	filetypes = { "solidity" },
	root_markers = { ".git" },
})

-- tsserver
vim.lsp.config("tsserver", {
	cmd = { "typescript-language-server", "--stdio" },
	filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
	root_markers = { "package.json", "tsconfig.json", "jsconfig.json", ".git" },
	on_attach = on_attach,
	-- on_attach = function(client, bufnr)
	-- 	vim.api.nvim_create_autocmd("FileType", {
	-- 		pattern = { "html", "javascript", "typescript", "jsx", "tsx" },
	-- 		callback = function()
	-- 			require("nvim-ts-autotag").setup()
	-- 		end,
	-- 	})
	-- 	on_attach(client, bufnr)
	-- end,
})

-- rust_analyzer
vim.lsp.config("rust_analyzer", {
	cmd = { "rust-analyzer" },
	filetypes = { "rust" },
	root_markers = { "Cargo.toml", ".git" },
	on_attach = function(client, bufnr)
		-- Keymaps for Rust
		vim.keymap.set("n", "<leader>cb", ":!bacon check<CR>", { buffer = true, desc = "Bacon check" })
		on_attach(client, bufnr)
	end,
	settings = {
		["rust-analyzer"] = {
			-- checkOnSave = {
			-- 	command = "clippy", -- Bacon will handle background checks
			-- 	extraArgs = { "--no-deps" },
			-- },
			formatOnSave = true,
			diagnostics = {
				enable = true,
				experimental = { enable = true }, -- More aggressive checks
			},
		},
	},
})

-- clangd
vim.lsp.config("clangd", {
	filetypes = { "h", "c", "cpp", "cc", "objc", "objcpp" },
	cmd = { "clangd", "--background-index" },
	single_file_support = true,
	root_markers = {
		".clangd",
		".clang-tidy",
		".clang-format",
		"compile_commands.json",
		"compile_flags.txt",
		"configure.ac",
		".git",
	},
})

-- pyright
vim.lsp.config("pyright", {
	cmd = { "pyright-langserver", "--stdio" },
	filetypes = { "python" },
	root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" },
})

-- dockerls
vim.lsp.config("dockerls", {
	cmd = { "docker-langserver", "--stdio" },
	filetypes = { "dockerfile" },
	root_markers = { ".git" },
})

vim.lsp.config("html", {
	cmd = { "vscode-html-language-server", "--stdio" },
	filetypes = { "html" },
	init_options = {
		provideFormatter = true,
		embeddedLanguages = { css = true, javascript = true },
		configurationSection = { "html", "css", "javascript" },
	},
})

-- Enable all LSP servers
vim.lsp.enable({
	"yamlls",
	"buf_ls",
	"gopls",
	"lua_ls",
	"sqlls",
	"solidity_ls_nomicfoundation",
	-- "tsserver",
	"rust_analyzer",
	"clangd",
	"pyright",
	"dockerls",
	"html",
})
