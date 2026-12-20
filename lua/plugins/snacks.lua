vim.pack.add({
	{ src = "https://github.com/folke/snacks.nvim" },
})

require("snacks").setup({
	scroll = {
		enabled = true,

		animate = {
			duration = { step = 15, total = 250 },
			easing = "linear",
		},

		animate_repeat = {
			delay = 100,
			duration = { step = 5, total = 50 },
			easing = "linear",
		},
	},
	indent = {
		enabled = true,
		char = "│",
		only_scope = false,
		only_current = false,

		hl = "SnacksIndent",

		animate = {
			enabled = true,
			style = "out",
			easing = "linear",
			duration = {
				step = 20,
				total = 300,
			},
		},

		scope = {
			enabled = true,
			char = "│",
			underline = false,
			hl = "SnacksIndentScope",
		},

		chunk = {
			enabled = false,
		},
	},
})
