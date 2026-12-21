return {
	"catppuccin/nvim",
    enabled = false,
	name = "catppuccin",
	lazy = false,
	priority = 1000,

	opts = {
		background = {
			light = "latte",
			dark = "macchiato",
		},

		integrations = {
			cmp = true,
			gitsigns = true,
			treesitter = true,
			native_lsp = {
				enabled = true,
				underlines = {
					errors = { "undercurl" },
					hints = { "undercurl" },
					warnings = { "undercurl" },
					information = { "undercurl" },
				},
			},
		},

		custom_highlights = function(colors)
			return {
				["@lsp.type.namespace.rust"] = {
					fg = "#D4A85F",
				},
			}
		end,
	},

	config = function(_, opts)
		require("catppuccin").setup(opts)
		vim.cmd.colorscheme("catppuccin")
	end,
}
