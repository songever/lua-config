return {
    "mason-org/mason.nvim",
    event = "VeryLazy",
    dependencies = {
        "neovim/nvim-lspconfig",
        "mason-org/mason-lspconfig.nvim"
    },
    opts = {},
    config = function (_, opts)
        require("mason").setup(opts)
        local registry = require("mason-registry")

        local function setup(name, config)
            local success, package = pcall(registry.get_package, name)
            if success and not package:is_installed() then
                package:install()
            end
            local nvim_lsp = require("mason-lspconfig").get_mappings().package_to_lspconfig[name]
            vim.lsp.config(nvim_lsp, config)
            vim.lsp.enable(nvim_lsp)
        end
        
        local configs = {}
        configs["lua-language-server"] = {
            root_dir = function(bufnr, on_dir)
                local file = vim.api.nvim_buf_get_name(bufnr)
                local root = vim.fs.root(file, {
                    { ".emmyrc.json", ".luarc.json", ".luarc.jsonc" },
                    { ".luacheckrc", ".stylua.toml", "stylua.toml", "selene.toml", "selene.yml" },
                    ".git",
                })
                on_dir(root or vim.fs.dirname(file))
            end,
            settings = {
                Lua = {
                    diagnostics = {
                        globals = { "vim" }
                    }
                }
            }
		}

        for lsp, config in pairs(configs) do
            setup(lsp, config)
        end
        vim.diagnostic.config({
            virtual_text = true,
            virtual_lines = false,
        })
    end
}
