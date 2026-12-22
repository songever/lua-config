return {
    root_dir = function(bufnr, on_dir)
        local file = vim.api.nvim_buf_get_name(bufnr)
        local root = vim.fs.root(file, { "rust-analyzer.toml", "Cargo.toml", })

        on_dir(root or vim.fs.dirname(file))
    end,

    settings = {
        ["rust-analyzer"] = {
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
