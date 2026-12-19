vim.pack.add({
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
})

require("lualine").setup({
	options = {
		theme = "auto",
		globalstatus = true,
		component_separators = "",
		section_separators = {
			left = "",
			right = "",
		},
		icons_enabled = false,
	},

	sections = {
		lualine_a = { "mode" },
		lualine_b = { "branch" },
		lualine_c = { "filename" },

		lualine_x = {
			"encoding",
			"fileformat",
			"filetype",
		},

		lualine_y = { "progress" },
		lualine_z = { "location" },
	},
})
