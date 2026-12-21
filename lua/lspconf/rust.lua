return {
    root_dir = function(bufnr, on_dir)
        local file = vim.api.nvim_buf_get_name(bufnr)
        local root = vim.fs.root(file, { ".git" })

        on_dir(root or vim.fs.dirname(file))
    end,

    settings = {
        ["rust-analyzer"] = {
            linkedProjects = {
                "Cargo.toml",
            },

            cargo = {
                allTargets = false,
                target = nil,
            },

            files = {
                exclude = {
                    "**/target/**",
                    "**/.git/**",
                },
            },
        },
    }
}
