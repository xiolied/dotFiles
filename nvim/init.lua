-- Leader
vim.g.mapleader = " "
vim.g.maplocalleader = " "
-- Options
vim.o.cursorline = true
vim.o.smartindent = true
vim.o.autoindent = true
vim.o.number = true
vim.o.relativenumber = true
vim.o.expandtab = true
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.termguicolors = true
vim.o.signcolumn = "yes"
vim.o.scrolloff = 8
vim.o.colorcolumn = "100"
vim.o.pumheight = 20
vim.o.foldcolumn = "0"
vim.o.statuscolumn = ""
vim.o.cmdheight = 1
vim.o.hlsearch = true
vim.o.laststatus = 2
vim.o.showmode = false
vim.o.statusline = "%{%v:lua.vague_statusline()%}"
vim.o.showtabline = 2
vim.o.tabline = "%!v:lua.vague_bufferline()"

vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- Plugins
-- colorscheme
 vim.pack.add({ "https://github.com/vague-theme/vague.nvim" })
vim.cmd.colorscheme("vague")
--vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "BlinkCmpMenuSelection", { bg = "#404050", bold = true })

-- devicons (used by oil, nvim-tree, telescope, lualine, mini.tabline)
vim.pack.add({ "https://github.com/nvim-tree/nvim-web-devicons" })
require("nvim-web-devicons").setup()


-- Optional

-- autopairs
vim.pack.add({ "https://github.com/windwp/nvim-autopairs" })
require("nvim-autopairs").setup()

-- fidget
vim.pack.add({ "https://github.com/j-hui/fidget.nvim" })
require("fidget").setup()

-- highlight colors
vim.pack.add({ "https://github.com/brenoprata10/nvim-highlight-colors" })
require("nvim-highlight-colors").setup()

-- oil
vim.pack.add({ "https://github.com/stevearc/oil.nvim" })
require("oil").setup({
	default_file_explorer = true,
	columns = { "icon" },
	view_options = { show_hidden = true },
})

require("plugins.statusline")
require("plugins.telescope")
require("plugins.treesitter")
require("plugins.mini-cmdline")
require("plugins.tabline")
--require("plugins.blink-cmp")
require("plugins.lsp")

-- inline error messages
vim.pack.add({ "https://github.com/rachartier/tiny-inline-diagnostic.nvim" })
require("tiny-inline-diagnostic").setup({
	preset = "powerline",
	options = {
		use_icons_from_diagnostic = true,
	},
})

-- markdown file format
vim.pack.add({ "https://github.com/meanderingprogrammer/render-markdown.nvim" })
require("render-markdown").setup()

-- Keybinds
vim.keymap.set("n", "<leader>pv", "<cmd>Oil<CR>", { silent = true, desc = "Open file explorer" })
vim.keymap.set("n", "<leader>fm", function()
	require("conform").format({ async = true })
end, { desc = "Format file" })
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
