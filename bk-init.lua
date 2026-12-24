vim.cmd("filetype plugin indent on")
vim.cmd("syntax enable")
vim.opt.termguicolors = true
vim.cmd.colorscheme("habamax")

vim.opt.tabstop = 4       -- Display tab characters at 4-column stops
vim.opt.shiftwidth = 4    -- Indent/unindent by 4 spaces
vim.opt.softtabstop = 4   -- Tab and Backspace operate in 4-space steps
vim.opt.expandtab = true -- Insert spaces instead of tab characters

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp", "objc", "objcpp" },
  callback = function()
    vim.lsp.start({
      name = "clangd",
      cmd = { "clangd" },
      root_dir = vim.fn.getcwd(),
    })
  end,
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local opts = { buffer = args.buf }

    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  end,
})

vim.pack.add {{
  src = 'https://github.com/mrcjkb/haskell-tools.nvim',
  -- To avoid being surprised by breaking changes,
  -- I recommend you set a version range
  version = vim.version.range('^10')
}}

vim.pack.add({
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})
vim.api.nvim_create_autocmd("FileType", {
  pattern = "haskell",
  callback = function()
    -- Enable Tree-sitter highlighting, falling back to legacy syntax.
    local ok = pcall(vim.treesitter.start)
    if not ok then
      vim.bo.syntax = "haskell"
    end

    -- Find the Haskell project root.
    local markers = vim.fs.find(
      { "hie.yaml", "cabal.project", "stack.yaml", "package.yaml", ".git" },
      { upward = true }
    )

    local root_dir = markers[1]
        and vim.fs.dirname(markers[1])
        or vim.fn.getcwd()

    -- Start Haskell Language Server.
    vim.lsp.start({
      name = "hls",
      cmd = { "haskell-language-server-wrapper", "--lsp" },
      root_dir = root_dir,

      on_attach = function(_, bufnr)
        vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"

        local opts = { buffer = bufnr }

        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
      end,
    })
  end,
})
