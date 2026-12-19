vim.pack.add({
	{ src = "https://github.com/stevearc/conform.nvim" },
})

require("conform").setup({
	formatters_by_ft = {
		javascript = { "prettier" },
		javascriptreact = { "prettier" },
		typescript = { "prettier" },
		typescriptreact = { "prettier" },
		json = { "prettier" },
		css = { "prettier" },
		html = { "prettier" },
		lua = { "stylua" },
		rust = { "rustfmt" },
	},
})

-- format on save function
local function save_and_format()
	require("conform").format({
		async = false,
		lsp_fallback = true,
		timeout_ms = 3000,
	})

	vim.cmd("write")
end

-- format on save keymap
vim.keymap.set({ "n", "i" }, "<C-s>", function()
	if vim.fn.mode() == "i" then
		vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", false)
	end

	save_and_format()
end, { desc = "Save and format file" })
