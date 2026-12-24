local before_init = vim.lsp.config.rust_analyzer.before_init

-- 只补充当前工作区的 Cargo 特性，其余配置交给 rust-analyzer 处理。
local function read_features(path)
    local source = table.concat(vim.fn.readfile(path), "\n")
    local parser = vim.treesitter.get_string_parser(source, "toml")
    local root = parser:parse()[1]:root()
    assert(not root:has_error(), "invalid TOML")

    local function text(node)
        return vim.treesitter.get_node_text(node, source)
    end

    local function feature_list(value)
        if value:type() == "string" and text(value):sub(2, -2) == "all" then
            return "all"
        end
        assert(value:type() == "array", 'expected a list of features or "all"')
        local features = {}
        for item in value:iter_children() do
            if item:named() and item:type() ~= "comment" then
                assert(item:type() == "string", "expected a feature name")
                table.insert(features, text(item):sub(2, -2))
            end
        end
        return features
    end

    for node in root:iter_children() do
        if node:type() == "table" and text(node:named_child(0)) == "cargo" then
            for pair in node:iter_children() do
                if pair:type() == "pair" and text(pair:named_child(0)) == "features" then
                    return feature_list(pair:named_child(1))
                end
            end
        elseif node:type() == "pair" and text(node:named_child(0)) == "cargo.features" then
            return feature_list(node:named_child(1))
        end
    end
end

return {
    before_init = function(params, config)
        local path = config.root_dir and vim.fs.joinpath(config.root_dir, "rust-analyzer.toml")
        if path and vim.fn.filereadable(path) == 1 then
            local ok, features = pcall(read_features, path)
            if not ok then
                vim.notify(path .. ": " .. tostring(features), vim.log.levels.WARN)
            elseif features then
                config.settings["rust-analyzer"].cargo.features = features
            end
        end
        if before_init then
            before_init(params, config)
        end
    end,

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
