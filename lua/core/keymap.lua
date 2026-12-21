vim.g.mapleader = " "

vim.keymap.set("n", "<leader>ckl", ":checkhealth vim.lsp", {})

vim.keymap.set("n", "<A-k>", "<Cmd>move .-2<CR>", { silent = true })
vim.keymap.set("n", "<A-j>", "<Cmd>move .+1<CR>", { silent = true })

vim.keymap.set("x", "<A-k>", ":move '<-2<CR>gv", { silent = true })
vim.keymap.set("x", "<A-j>", ":move '>+1<CR>gv", { silent = true })
