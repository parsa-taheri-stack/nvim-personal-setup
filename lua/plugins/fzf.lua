vim.pack.add({
	{ src = "https://github.com/ibhagwan/fzf-lua" },
})

require("fzf-lua").setup({
	winopts = {
		height = 0.60,
		width = 0.70,
		row = 0.35,
		col = 0.50,
		border = "single",
		preview = {
			hidden = true,
		},
	},

	fzf_opts = {
		["--layout"] = "reverse",
		["--info"] = "hidden",
		["--border"] = "none",
		["--padding"] = "1",
	},

	files = {
		previewer = false,
	},

	grep = {
		previewer = false,
	},
})

-- local map = vim.keymap.set
-- map("n", "<leader>ff", "<cmd>FzfLua files<cr>", { desc = "Find Files" })
-- map("n", "<leader>fg", "<cmd>FzfLua live_grep<cr>", { desc = "Live Grep" })
-- map("n", "<leader>fb", "<cmd>FzfLua buffers<cr>", { desc = "Buffers" })
-- map("n", "<leader>fr", "<cmd>FzfLua oldfiles<cr>", { desc = "Recent Files" })
-- map("n", "<leader>fh", "<cmd>FzfLua helptags<cr>", { desc = "Help Tags" })
-- map("n", "<leader>fc", "<cmd>FzfLua commands<cr>", { desc = "Commands" })
