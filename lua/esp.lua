local key = vim.keymap

---- esp32.nvim ----
local esp = require("esp32")

key.set("n", "<leader>Rb", require("esp32").build, {
    desc = "ESP32: Build",
})

key.set("n", "<leader>Rf", function()
    require("esp32").pick("flash")
end, {
    desc = "ESP32: Pick & Flash",
})

esp.setup()
