require("config.keymaps")
require("config.autocmds")

for _, file in ipairs(vim.fn.glob(vim.fn.stdpath("config") .. "/lua/plugins/*.lua", false, true)) do
	dofile(file)
end

require("config.options")
