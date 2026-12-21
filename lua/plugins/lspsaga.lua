return {
	"nvimdev/lspsaga.nvim",
	lazy = false,
	opts = {
		finder = {
			keys = {
				toggle_or_open = "<CR>",
			},
		},

        lightbulb = {
            enable = true,
            sign = true,
            virtual_text = false,
        },

        symbol_in_winbar = {
            enable = true,
            show_file = true,
            folder_level = 1,
            separator = " › ",
        }
	},
	keys = {
		{ "<leader>lr", ":Lspsaga rename<CR>" },
		{ "<leader>lc", ":<cmd>Lspsaga code_action<CR>", mode = { "n", "v" }, desc = "Code action" },
		{ "<leader>ld", ":Lspsaga goto_definition<CR>" },
		{
			"<leader>lh",
			function()
				vim.lsp.buf.hover({
					border = "rounded",
					max_width = 100,
					max_height = 30,
				})
			end,
			desc = "Hover documentation",
		},
		{ "<leader>lR", ":Lspsaga finder<CR>" },
		{ "<leader>ln", ":Lspsaga diagnostic_jump_next<CR>" },
		{ "<leader>lp", ":Lspsaga diagnostic_jump_prev<CR>" },
	},
}
