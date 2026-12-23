vim.pack.add({
	"https://github.com/nvim-mini/mini.nvim",
	"https://github.com/rafamadriz/friendly-snippets",
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main" },
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/stevearc/oil.nvim",
	"https://github.com/rachartier/tiny-cmdline.nvim",
	"https://github.com/mfussenegger/nvim-lint",
	"https://github.com/stevearc/conform.nvim",
	"https://github.com/folke/snacks.nvim",
	"https://github.com/Aietes/esp32.nvim",
	"https://github.com/coder/claudecode.nvim",
})

---- oil ----
require("oil-nvim")

---- mini ----
require("mini")

---- snacks ----
require("snack")

---- nvim treesitter ----
require("treesitter")

---- claude ----
require("claude")

---- esp32.nvim ----
require("esp")

---- lsp ----
require("lsp")

-- lint ---
require("linter")

--- formatter ---
require("formatter")

---- mason ----
require("mason").setup()

---- quickswitch ----
require("quickswitch")
