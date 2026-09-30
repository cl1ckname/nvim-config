-- Neovim 0.11+ native LSP configuration (pure native API, no lspconfig)
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

local function pick(name, opts)
	return function()
		require("telescope.builtin")[name](vim.tbl_extend("force", { jump_to_single_result = false }, opts or {}))
	end
end

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local opts = { noremap = true, silent = true, buffer = ev.buf }
		vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
		vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
		vim.keymap.set("n", "gd", pick("lsp_definitions", { file_ignore_patterns = {} }), opts)
		vim.keymap.set("n", "ga", vim.lsp.buf.code_action, opts)
		vim.keymap.set("n", "gi", pick("lsp_implementations"), opts)
		vim.keymap.set("n", "gr", pick("lsp_references"), opts)
		vim.keymap.set("n", "gP", function()
			vim.lsp.buf.typehierarchy("supertypes")
		end, opts)
		vim.keymap.set("n", "gC", function()
			vim.lsp.buf.typehierarchy("subtypes")
		end, opts)
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
		vim.keymap.set("i", "<leader>ca", vim.lsp.buf.code_action, opts)
		vim.keymap.set("n", "<space>rr", vim.lsp.buf.rename, opts)
		vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, opts)
		vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
		vim.keymap.set("n", "<space>wa", vim.lsp.buf.add_workspace_folder, opts)
		vim.keymap.set("n", "<space>wr", vim.lsp.buf.remove_workspace_folder, opts)
		vim.keymap.set("n", "<space>wl", function()
			print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
		end, opts)
		vim.keymap.set("n", "<space>D", vim.lsp.buf.type_definition, opts)
		vim.keymap.set("n", "<space>e", vim.diagnostic.open_float, opts)
		vim.keymap.set("n", "<space>q", vim.diagnostic.setloclist, opts)
		vim.keymap.set("n", "ff", function()
			require("conform").format({ async = true, lsp_format = "fallback" })
		end, opts)
		vim.keymap.set("n", "[k", function()
			vim.diagnostic.jump({ count = -1 })
		end, opts)
		vim.keymap.set("n", "]k", function()
			vim.diagnostic.jump({ count = 1 })
		end, opts)
	end,
})

-- Global LSP configuration
vim.lsp.config("*", {
	capabilities = capabilities,
})

-- yamlls
vim.lsp.config("yamlls", {
	cmd = { "yaml-language-server", "--stdio" },
	filetypes = { "yaml", "yaml.docker-compose", "yaml.gitlab", "yml" },
	root_markers = { ".git" },
	on_attach = function(client, _)
		client.server_capabilities.documentFormattingProvider = true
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

-- pfcgo (Pure Function Checker)
vim.lsp.config("pfcgo", {
	cmd = { "pfcgo-lsp" },
	filetypes = { "go" },
	root_markers = { "go.mod", "go.work", ".git" },
})

-- gopls
vim.lsp.config("gopls", {
	cmd = { "gopls" },
	filetypes = { "go", "gomod", "gosum", "gotmpl", "gotexttmpl", "gohtmltmpl" },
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
			templateExtensions = { "tmpl", "gotmpl", "tpl", "gohtml", "gotext" },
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
vim.filetype.add({ extension = { sol = "solidity" } })

-- go templates (html/template, text/template)
-- .tmpl/.gohtml/.gotext already map to gotexttmpl/gohtmltmpl via go.nvim's ftdetect
vim.filetype.add({ extension = { gotmpl = "gotmpl", tpl = "gotmpl" } })
vim.lsp.config("solidity_ls_nomicfoundation", {
	cmd = { "nomicfoundation-solidity-language-server", "--stdio" },
	filetypes = { "solidity" },
	root_markers = { ".git" },
})

-- tsserver
vim.lsp.config("tsserver", {
	cmd = { "typescript-language-server", "--stdio" },
	filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
	root_markers = { "package.json", "tsconfig.json", "jsconfig.json", ".git" },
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
	on_attach = function(_, _)
		vim.keymap.set("n", "<leader>cb", ":!bacon check<CR>", { buffer = true, desc = "Bacon check" })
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
	on_init = function(client)
		if not client.root_dir then
			return
		end
		for _, marker in ipairs({ "sdkconfig", "idf_component.yml", "platformio.ini" }) do
			if vim.uv.fs_stat(client.root_dir .. "/" .. marker) then
				client.stop()
				return
			end
		end
	end,
})

-- clangd_esp32 (ESP-IDF / Xtensa / PlatformIO)
vim.lsp.config("clangd_esp32", {
	cmd = {
		"clangd",
		"--background-index",
		"--query-driver="
			.. vim.fn.expand("~")
			.. "/.platformio/packages/toolchain-xtensa-esp32/bin/xtensa-esp32-elf-*,"
			.. vim.fn.expand("~")
			.. "/.espressif/tools/xtensa-esp-elf/*/bin/xtensa-esp*-elf-*",
	},
	filetypes = { "h", "c", "cpp", "cc", "objc", "objcpp" },
	root_markers = { "sdkconfig", "idf_component.yml", "platformio.ini" },
	single_file_support = false,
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

-- idris2_lsp
vim.lsp.config("idris2_lsp", {
	cmd = { "idris2-lsp" },
	filetypes = { "idris2" },
	root_markers = { "*.ipkg", ".git" },
})

vim.cmd("cnoreabbrev rr lsp restart")
vim.cmd("cnoreabbrev LspRestart lsp restart")

-- Enable all LSP servers
vim.lsp.enable({
	"yamlls",
	"buf_ls",
	-- "pfcgo",
	"gopls",
	"lua_ls",
	"sqlls",
	"solidity_ls_nomicfoundation",
	"tsserver",
	"rust_analyzer",
	"clangd",
	"clangd_esp32",
	"pyright",
	"dockerls",
	"html",
	"idris2_lsp",
})
