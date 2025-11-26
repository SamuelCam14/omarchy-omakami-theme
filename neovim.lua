return {
	{
		"bjarneo/aether.nvim",
		name = "aether",
		priority = 1000,
		opts = {
			disable_italics = false,
			colors = {
				-- Monotone shades (base00-base07)
				base00 = "#161616", -- Default background
				base01 = "#434343", -- Lighter background (status bars)
				base02 = "#161616", -- Selection background
				base03 = "#585858", -- Comments, invisibles
				base04 = "#e5dcd2", -- Dark foreground
				base05 = "#f4f4f4", -- Default foreground
				base06 = "#f4f4f4", -- Light foreground
				base07 = "#e5dcd2", -- Light background

				-- Accent colors (base08-base0F)
				base08 = "#af706d", -- Variables, errors, red
				base09 = "#d1a5a3", -- Integers, constants, orange
				base0A = "#dfba6a", -- Classes, types, yellow
				base0B = "#899ea2", -- Strings, green
				base0C = "#aab7bb", -- Support, regex, cyan
				base0D = "#9f9dab", -- Functions, keywords, blue
				base0E = "#aea9ad", -- Keywords, storage, magenta
				base0F = "#f1dcad", -- Deprecated, brown/yellow
			},
		},
		config = function(_, opts)
			require("aether").setup(opts)
			vim.cmd.colorscheme("aether")

			-- Enable hot reload
			require("aether.hotreload").setup()
		end,
	},
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "aether",
		},
	},
}
