vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true

vim.opt.autoindent = true
vim.opt.smartindent = true

vim.opt.number = true
vim.opt.relativenumber = true

vim.g.autoformat = true

vim.opt.whichwrap:append("<,>,[,],h,l")
vim.diagnostic.enable(false)

vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

vim.opt.keymap = ""
vim.opt.iminsert = 0
vim.opt.imsearch = 0
vim.opt_local.formatoptions:remove({ "r", "o", "c" })

vim.opt.fillchars = {
	vert = "│",
	horiz = "─",
	horizup = "┴",
	horizdown = "┬",
	vertleft = "┤",
	vertright = "├",
	verthoriz = "┼",
}

vim.api.nvim_set_hl(0, "WinSeparator", {
	fg = "#242A35",
	bg = "NONE",
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function()
		vim.opt_local.formatoptions:remove({ "r", "o" })
	end,
})

vim.opt.formatoptions:remove({ "r", "o" })
vim.opt.clipboard = "unnamedplus"

vim.cmd.colorscheme("tokyonight")
