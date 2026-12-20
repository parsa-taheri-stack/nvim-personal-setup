vim.pack.add({
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{ src = "https://github.com/saghen/blink.lib" },
	{ src = "https://github.com/saghen/blink.cmp" },
})

require("blink.cmp").build():pwait()

require("blink.cmp").setup({
	completion = {
		menu = {
			auto_show = false,
			scrollbar = false,
		},

		trigger = {
			show_on_keyword = false,
			show_on_trigger_character = false,
			prefetch_on_insert = true,
		},

		ghost_text = {
			enabled = false,
		},

		documentation = {
			auto_show = false,
		},

		list = {
			selection = {
				preselect = true,
				auto_insert = false,
			},
		},
	},

	signature = {
		enabled = false,
	},

	sources = {
		default = { "lsp", "path", "buffer" },

		providers = {
			lsp = {
				score_offset = 100,
			},

			path = {
				score_offset = 50,
			},

			buffer = {
				score_offset = 0,
				min_keyword_length = 3,
			},
		},
	},

	keymap = {
		preset = "default",
		["<C-space>"] = { "show" },
		["<Tab>"] = { "select_next", "fallback" },
		["<S-Tab>"] = { "select_prev", "fallback" },
		["<Return>"] = { "accept", "fallback" },
	},
})

local servers = {
	"vtsls",
	"lua_ls",
	"rust_analyzer",
	"pyright",
	"clangd",
	"gopls",
	"bashls",
	"html",
	"cssls",
	"jsonls",
	"yamlls",
	"eslint",
}

require("mason").setup()

require("mason-lspconfig").setup({
	ensure_installed = servers,
	automatic_enable = true,
})

local capabilities = require("blink.cmp").get_lsp_capabilities()

vim.lsp.config("*", {
	capabilities = capabilities,
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
		},
	},
})

vim.lsp.config("vtsls", {
	settings = {
		typescript = {
			suggest = { completeFunctionCalls = true },
		},
	},
})
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(event)
		local opts = { buffer = event.buf }
		local map = vim.keymap.set

		map("n", "gd", vim.lsp.buf.definition, opts)
		map("n", "gD", vim.lsp.buf.declaration, opts)
		map("n", "gr", vim.lsp.buf.references, opts)
		map("n", "gi", vim.lsp.buf.implementation, opts)

		map("n", "K", vim.lsp.buf.hover, opts)

		map("n", "<leader>rn", vim.lsp.buf.rename, opts)
		map("n", "<leader>ca", vim.lsp.buf.code_action, opts)
		map("n", "<leader>lf", function()
			vim.lsp.buf.format({ async = true })
		end, opts)

		map("n", "[d", vim.diagnostic.goto_prev, opts)
		map("n", "]d", vim.diagnostic.goto_next, opts)
		map("n", "<leader>ld", vim.diagnostic.open_float, opts)
	end,
})

vim.diagnostic.config({
	signs = true,
	virtual_text = true,
	underline = true,
	update_in_insert = false,
	severity_sort = true,

	float = {
		border = "single",
		source = true,
	},
})
