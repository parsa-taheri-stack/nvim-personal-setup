vim.pack.add({
	{
		src = "https://github.com/nvim-neo-tree/neo-tree.nvim",
		version = vim.version.range("3"),
	},
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/MunifTanjim/nui.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
})

require("neo-tree").setup({
	close_if_last_window = true,
	popup_border_style = "single",

	enable_git_status = false,
	enable_diagnostics = false,

	filesystem = {
		filtered_items = {
			visible = false,
			hide_dotfiles = false,
			hide_gitignored = true,
		},

		follow_current_file = {
			enabled = true,
		},

		hijack_netrw_behavior = "disabled",
		use_libuv_file_watcher = true,
	},

	window = {
		position = "left",
		width = 28,
		mapping_options = {
			noremap = true,
			nowait = true,
		},
	},

	default_component_configs = {
		indent = {
			with_markers = true,
			indent_size = 2,
			padding = 0,
		},

		icon = {
			folder_closed = "",
			folder_open = "",
			folder_empty = "",
			default = "",
		},

		name = {
			trailing_slash = false,
			use_git_status_colors = false,
		},

		git_status = {
			symbols = {
				added = "",
				modified = "",
				deleted = "",
				renamed = "",
				untracked = "",
				ignored = "",
				unstaged = "",
				staged = "",
				conflict = "",
			},
		},
	},

	sources = { "filesystem" },
})
