vim.pack.add({
	{
		src = "https://github.com/nvim-treesitter/nvim-treesitter",
	},
})

require("nvim-treesitter").setup({
	ensure_installed = {
		"javascript",
		"typescript",
		"jsx",
		"tsx",
		"rust",
		"html",
		"css",
		"json",
	},
})
