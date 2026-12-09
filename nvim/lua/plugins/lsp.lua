
-- Completion - blink.cmp
vim.pack.add({
	"https://github.com/L3MON4D3/LuaSnip",
	"https://github.com/xzbdmw/colorful-menu.nvim",
	"https://github.com/saghen/blink.lib",
	"https://github.com/saghen/blink.cmp",
})
require("luasnip").setup({})
require("colorful-menu").setup()
local cmp = require("blink.cmp")
cmp.build():pwait()
cmp.setup({
	cmdline = { enabled = false },
	keymap = { preset = "default" },
	appearance = { nerd_font_variant = "mono" },

	completion = {
		menu = {
			--			border = "single",
			draw = {
				treesitter = { "lsp" },
				columns = { { "kind_icon" }, { "label", "label_description", gap = 1 } },
				components = {
					label = {
						text = function(ctx)
							return require("colorful-menu").blink_components_text(ctx)
						end,
						highlight = function(ctx)
							return require("colorful-menu").blink_components_highlight(ctx)
						end,
					},
				},
			},
		},
		documentation = {
			auto_show = false,
			window = { border = "single" },
			treesitter_highlighting = true,
		},
	},
	signature = {
		--		enabled = true,
		window = {
			border = "single",
			treesitter_highlighting = true,
		},
	},
})

-- LSP
vim.pack.add({
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason-lspconfig.nvim",
})

vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = { globals = { "vim" } },
			workspace = {
				checkThirdParty = false,
				library = { vim.env.VIMRUNTIME, "${3rd}/luv/library" },
			},
		},
	},
})

vim.lsp.config("qmlls", {
	cmd = { "qmlls", "-E" },
	filetypes = { "qml", "qmljs" },
	root_markers = { "shell.qml", "qmldir", ".git" },
})

vim.lsp.config("clangd", {
	cmd = { "clangd", "--header-insertion-decorators=0", "--function-arg-placeholders=false" },
})

require("mason").setup({
	ui = {
		icons = {
			package_installed = "󰄳 ",
			package_pending = " ",
			package_uninstalled = " ",
		},
	},
})
require("mason-lspconfig").setup()

vim.lsp.config("rust_analyzer", {
	settings = {
		["rust-analyzer"] = {
			check = { command = "clippy" },
		},
	},
})
vim.lsp.enable("rust_analyzer")
-- Formatting
vim.pack.add({ "https://github.com/stevearc/conform.nvim" })
require("conform").setup({
	formatters_by_ft = {
		rust = { "rustfmt" },
		lua = { "stylua" },
		c = { "clang_format" },
		css = { "prettier" },
		html = { "prettier" },
		json = { "prettier" },
		jsonc = { "prettier" },
		javascript = { "prettier" },
	},
})
