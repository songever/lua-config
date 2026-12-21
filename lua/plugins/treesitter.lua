return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",

	config = function()
		require("nvim-treesitter").install({
			"rust",
			"toml",
			"lua",
			"json",
			"markdown",
			"haskell",
		})

		vim.api.nvim_create_autocmd("FileType", {
			pattern = {
				"rust",
				"toml",
				"lua",
				"json",
				"markdown",
				"haskell",
			},
			callback = function()
				vim.treesitter.start()
			end,
		})
	end,
}
