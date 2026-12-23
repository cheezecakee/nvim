local key = vim.keymap

---- oil ----
local Oil = require("oil")

Oil.setup({
	delete_to_trash = true, -- deletes can be undone
	skip_confirm_for_simple_edits = true, -- no popup for a single rename/create
	watch_for_changes = true, -- stays in sync with git, the terminal, etc.

	view_options = {
		show_hidden = true,
		natural_order = true,
	},

	lsp_file_methods = {
		autosave_changes = "unmodified", -- save import fixes in files you haven't edited
	},

	float = {
		max_width = 0.8,
		max_height = 0.8,
		border = "rounded",
	},

	keymaps = {
		["<C-h>"] = false, -- used to hide Snacks notifications
		["<C-s>"] = false,
		["<leader>v"] = { "actions.select", opts = { vertical = true } },
		["<leader>s"] = { "actions.select", opts = { horizontal = true } },
	},

	default_file_explorer = true,
	columns = {
		"icon",
		-- "permissions",
		-- "size",
		-- "mtime",
	},
	-- Buffer-local options to use for oil buffers
	buf_options = {
		buflisted = false,
		bufhidden = "hide",
	},
	dependencies = { { "echasnovski/mini.icons", opts = {} } },
})

key.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
key.set("n", "<leader>-", require("oil").toggle_float)
