
-- mini.cmdline
vim.pack.add({ "https://github.com/nvim-mini/mini.cmdline" })
require("mini.cmdline").setup({
	autocomplete = {
		enable = true,
		delay = 0,
		predicate = nil,
		map_arrows = true,
	},
	autocorrect = {
		enable = true,
		func = nil,
	},
	autopeek = {
		enable = false,
	},
})
