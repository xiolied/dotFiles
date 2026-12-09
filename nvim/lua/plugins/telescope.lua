
-- telescope
vim.pack.add({
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/nvim-telescope/telescope-fzf-native.nvim",
	"https://github.com/nvim-telescope/telescope.nvim",
})
require("telescope").setup({
	defaults = {},
	pickers = {
		find_files = {
			theme = "cursor",
			previewer = false,
			hidden = true,
		},
	},
})
