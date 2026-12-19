vim.pack.add({
	{ src = "https://github.com/akinsho/bufferline.nvim" },
})

require("bufferline").setup({
	options = {
		mode = "buffers",
		style_preset = require("bufferline").style_preset.minimal,

		numbers = "none",
		close_command = "bdelete! %d",
		right_mouse_command = "bdelete! %d",

		diagnostics = false,
		show_buffer_icons = false,
		show_buffer_close_icons = false,
		show_close_icon = false,
		show_tab_indicators = false,

		separator_style = "thin",
		always_show_bufferline = true,

		color_icons = false,
		indicator = {
			style = "none",
		},

		offsets = {},
	},
})
