local before_init = vim.lsp.config.rust_analyzer.before_init

local function read_options(path)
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

    local options = {}
    local function read_pair(prefix, pair)
        local key = prefix .. text(pair:named_child(0))
        local value = pair:named_child(1)
        if key == "cargo.features" then
            options.features = feature_list(value)
        elseif key == "check.workspace" then
            options.package_only = text(value) == "false"
        end
    end

    for node in root:iter_children() do
        if node:type() == "table" then
            local prefix = text(node:named_child(0)) .. "."
            for pair in node:iter_children() do
                if pair:type() == "pair" then
                    read_pair(prefix, pair)
                end
            end
        elseif node:type() == "pair" then
            read_pair("", node)
        end
    end
    return options
end

local function apply_options(config, options)
    local ra = config.settings["rust-analyzer"]
    if options.features then
        ra.cargo.features = options.features
    end
    if not options.package_only then
        return
    end

    -- check.workspace 只控制保存检查，构建过程宏时也要限制到当前包。
    ra.check = ra.check or {}
    ra.check.workspace = false
    local cmd = {
        "cargo", "check", "--quiet", "--message-format=json", "--keep-going",
        "--manifest-path", vim.fs.joinpath(config.root_dir, "Cargo.toml"),
    }
    local features = ra.cargo.features
    if features == "all" then
        table.insert(cmd, "--all-features")
    elseif features and #features > 0 then
        table.insert(cmd, "--features=" .. table.concat(features, ","))
    end
    ra.cargo.buildScripts = ra.cargo.buildScripts or {}
    ra.cargo.buildScripts.overrideCommand = cmd
end

return {
    before_init = function(params, config)
        local path = config.root_dir and vim.fs.joinpath(config.root_dir, "rust-analyzer.toml")
        if path and vim.fn.filereadable(path) == 1 then
            local ok, options = pcall(read_options, path)
            if ok then
                apply_options(config, options)
            else
                vim.notify(path .. ": " .. tostring(options), vim.log.levels.WARN)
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
