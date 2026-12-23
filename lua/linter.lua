local lint = require("lint")

local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })

lint.linters_by_ft = {
	javascript = { "biomejs" },
	typescript = { "biomejs" },
	javascriptreact = { "biomejs" },
	typescriptreact = { "biomejs" },
	svelte = { "biomejs" },
	python = { "pylint" },
	markdown = { "markdownlint-cli2" },
	nix = { "statix" },
}

local pylint = lint.linters.pylint
pylint.args = vim.list_extend({
	"--disable=missing-module-docstring,missing-class-docstring,missing-function-docstring,unused-argument",
}, pylint.args)

vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
	group = lint_augroup,
	callback = function()
		lint.try_lint()
	end,
})

vim.keymap.set("n", "<leader>l", function()
	lint.try_lint()
end, { desc = "Trigger linting for current file" })
