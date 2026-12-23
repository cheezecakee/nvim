local key = vim.keymap

key.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
key.set("n", "<leader>f", vim.lsp.buf.format, { desc = "Format Local buffer" })
key.set("n", "<leader>df", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

vim.diagnostic.config({
	virtual_text = true,
})

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = vim.tbl_deep_extend("force", capabilities, require("mini.completion").get_lsp_capabilities())

vim.lsp.config("*", { capabilities = capabilities })

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
		},
	},
})

vim.lsp.config("clangd", require("esp32").lsp_config())

vim.lsp.enable({
	"lua_ls",
	"marksman",
	"gopls",
	"clangd",
	"basedpyright",
})
