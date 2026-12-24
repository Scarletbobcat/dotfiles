-- Sets LazyVim's active colorscheme.
-- To switch, change the name here, run `chezmoi apply`, and restart nvim.
-- Available themes are loaded by lua/plugins/all-themes.lua.
return {
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "everforest",
			background = "soft",
		},
	},
}
