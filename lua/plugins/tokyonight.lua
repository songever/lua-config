return {
	"folke/tokyonight.nvim",
    enabled = true,
	opts = {},
	config = function(_, opts)
		require("tokyonight").setup(opts)
		local function set_rust_highlights()
			local groups = {
				-- User-defined types
				-- ["@type.rust"] = {
				-- 	fg = "#e0af68",
				-- },

				-- ["@type.definition.rust"] = {
				-- 	fg = "#e0af68",
				-- 	bold = true,
				-- },

				-- ["@constructor.rust"] = {
				-- 	fg = "#e0af68",
				-- },

				-- ["@lsp.type.type.rust"] = {
				-- 	fg = "#e0af68",
				-- },

				-- ["@lsp.type.struct.rust"] = {
				-- 	fg = "#e0af68",
				-- },

				-- ["@lsp.type.enum.rust"] = {
				-- 	fg = "#e0af68",
                -- },
				--
				["@keyword.import.rust"] = {
					fg = "#bb9af7",
				},

				-- Built-in Rust types
				["@type.builtin.rust"] = {
					fg = "#2ac3de",
					italic = true,
				},

				-- Functions and methods
				-- ["@function.rust"] = {
				-- 	fg = "#7aa2f7",
				-- },

				["@function.method.rust"] = {
					fg = "#bb9af7",
				},

				-- ["@lsp.type.function.rust"] = {
				-- 	fg = "#7aa2f7",
				-- },

				["@lsp.type.method.rust"] = {
					fg = "#bb9af7",
				},

				-- Derive and attribute macros
				-- ["@attribute.rust"] = {
				-- 	fg = "#f7768e",
				-- 	italic = true,
				-- },

				-- ["@lsp.type.macro.rust"] = {
				-- 	fg = "#f7768e",
				-- 	italic = true,
				-- },
			}

			for group, value in pairs(groups) do
				vim.api.nvim_set_hl(0, group, value)
			end
		end

		vim.api.nvim_create_autocmd("ColorScheme", {
			pattern = "tokyonight",
			callback = set_rust_highlights,
		})
		vim.cmd("colorscheme tokyonight")
		set_rust_highlights()
	end,
}
