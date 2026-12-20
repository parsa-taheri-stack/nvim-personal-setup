vim.g.mapleader = " "
vim.g.maplocalleader = " "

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

		map("n", "[d", vim.diagnostic.goto_prev, opts)
		map("n", "]d", vim.diagnostic.goto_next, opts)

		map("n", "<leader>lf", function()
			vim.lsp.buf.format({ async = true })
		end, opts)
	end,
})

vim.keymap.set({ "n", "x" }, "p", '"+P', { desc = "Paste from system clipboard" })

vim.keymap.set({ "n", "v" }, "y", '"+y', { desc = "Copy to clipboard" })
vim.keymap.set("n", "yy", '"+yy', { desc = "Copy line to clipboard" })

vim.keymap.set("n", "<C-Left>", "<C-w>h", { desc = "Go to left window" })
vim.keymap.set("n", "<C-Down>", "<C-w>j", { desc = "Go to lower window" })
vim.keymap.set("n", "<C-Up>", "<C-w>k", { desc = "Go to upper window" })
vim.keymap.set("n", "<C-Right>", "<C-w>l", { desc = "Go to right window" })

vim.keymap.set("n", "<C-h>", "<C-w><", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-l>", "<C-w>>", { desc = "Increase window width" })
vim.keymap.set("n", "<C-j>", "<C-w>-", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-k>", "<C-w>+", { desc = "Increase window height" })

vim.keymap.set("n", "<leader>wv", "<C-w>v", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>ws", "<C-w>s", { desc = "Split window horizontally" })

vim.keymap.set("n", "<leader>wq", "<cmd>q!<cr>", { desc = "Close current window" })
vim.keymap.set("n", "<leader>wd", "<cmd>q!<cr>", { desc = "Close current window" })
vim.keymap.set("n", "<leader>q", "<cmd>q!<cr>", { desc = "Close current window" })
vim.keymap.set("n", "<leader>wo", "<C-w>o", { desc = "Close other windows" })

vim.keymap.set("n", "<leader>we", "<C-w>=", { desc = "Equalize window sizes" })

vim.keymap.set("n", "<leader><Space>", "<cmd>lua FzfLua.files()<cr>")
vim.keymap.set("n", "<leader>/", "<cmd>lua FzfLua.live_grep()<cr>")

-- vim.keymap.set("n", "<A-Up>", "<Cmd>execute 'move .-' . (v:count1 + 1)<CR>==", {
-- 	desc = "Move line up",
-- })
--
-- vim.keymap.set("n", "<A-Down>", "<Cmd>execute 'move .+' . v:count1<CR>==", {
-- 	desc = "Move line down",
-- })
vim.keymap.set("x", "<A-Up>", ":move '<-2<CR>gv=gv", { desc = "Move selection up" })
vim.keymap.set("x", "<A-Down>", ":move '>+1<CR>gv=gv", { desc = "Move selection down" })

vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", {
	desc = "Toggle Neo-tree",
})

-- vim.keymap.set("n", "<leader>e", function()
-- 	if vim.bo.filetype == "neo-tree" then
-- 		vim.cmd("Neotree close")
-- 	else
-- 		vim.cmd("Neotree filesystem reveal left")
-- 	end
-- end, { desc = "Toggle File Explorer" })

-- For explorer setup

-- vim.keymap.set("n", "<leader>e", function()
-- 	if vim.bo.filetype == "netrw" then
-- 		vim.cmd("Rex")
-- 	else
-- 		vim.cmd("Explore")
-- 	end
-- end, { desc = "Toggle Explorer" })

vim.keymap.set({ "n", "x", "o" }, "<C-Space>", function()
	require("flash").treesitter()
end)

local map = vim.keymap.set

map("n", "<S-Right>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next Buffer" })
map("n", "<S-Left>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Previous Buffer" })

map("n", "<leader>bp", "<cmd>BufferLineTogglePin<cr>", { desc = "Pin Buffer" })
map("n", "<leader>bd", "<cmd>bdelete!<cr>", { desc = "Close Buffer" })
map("n", "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", { desc = "Close Other Buffers" })

vim.keymap.set({ "n", "i", "v" }, "<C-s>", function()
	if vim.fn.mode() == "i" then
		vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", false)
	end

	require("conform").format({
		async = false,
		lsp_fallback = true,
		timeout_ms = 3000,
	})

	vim.cmd("write")
end, { desc = "Save and format file" })

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(event)
		local opts = { buffer = event.buf }

		vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
		vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
		vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
		vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)

		vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
		vim.keymap.set("n", "<leader>f", function()
			vim.lsp.buf.format({ async = true })
		end, opts)
	end,
})
