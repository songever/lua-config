require("core.basic")
require("core.keymap")
require("core.lazy")

require("nvim-treesitter").install({ "haskell" })
vim.api.nvim_create_autocmd("FileType", {
    pattern = "haskell",
    callback = function()
        vim.treesitter.start()
    end,
})
