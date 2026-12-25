return {
    "sindrets/diffview.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons",
    },
    cmd = {
        "DiffviewOpen",
        "DiffviewClose",
        "DiffviewFileHistory",
        "DiffviewRefresh",
    },
    opts = {},
    keys = {
        {
            "<leader>gd",
            "<cmd>DiffviewOpen<CR>",
            desc = "Git diff",
        },
        {
            "<leader>gh",
            "<cmd>DiffviewFileHistory<CR>",
            desc = "Git commit history",
        },
        {
            "<leader>gf",
            "<cmd>DiffviewFileHistory %<CR>",
            desc = "Git file history",
        },
        {
            "<leader>gf",
            ":DiffviewFileHistory<CR>",
            mode = "v",
            desc = "Git selection history",
        },
        {
            "<leader>gq",
            "<cmd>DiffviewClose<CR>",
            desc = "Close Git view",
        },
    },
}
