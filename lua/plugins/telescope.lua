return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	opts = {
		defaults = {
			sorting_strategy = "ascending",
			layout_strategy = "horizontal",
			layout_config = {
				prompt_position = "top",
			},
		},
	},
	keys = {
		{
			"<leader>ff",
			function()
				require("telescope.builtin").find_files()
			end,
			desc = "Find files",
		},
		{
			"<leader>fg",
			function()
				require("telescope.builtin").live_grep()
			end,
			desc = "Search text",
		},
		{
			"<leader>fb",
			function()
				require("telescope.builtin").buffers()
			end,
			desc = "Find buffers",
		},
		{
			"<leader>fs",
			function()
				require("telescope.builtin").lsp_document_symbols()
			end,
			desc = "Docuemnt symbols",
		},
        {
            "<leader>fw",
            function ()
                require("telescope.builtin").lsp_dynamic_workspace_symbols()
            end,
            desc = "Workspace symbols",
        },
        {
            "<leader>fr",
            function ()
                require("telescope.builtin").grep_string({
                    cwd = vim.fs.root(0, ".git") or vim.fn.getcwd(),
                    word_match = "-w",
                })
            end,
            desc = "Workspace symbols",
        },
	},
}
