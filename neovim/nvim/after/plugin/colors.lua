function ColorMyPencils(color)
	color = color or "rose-pine"
	vim.cmd.colorscheme(color)

	if vim.g.neovide then
		-- Neovide has no terminal behind it, so a "none" background renders black.
		-- Mimic WezTerm instead: its Catppuccin Frappe background at 0.95 opacity
		-- (see wezterm/.wezterm.lua).
		local wezterm_bg = "#303446"
		vim.api.nvim_set_hl(0, "Normal", { bg = wezterm_bg })
		vim.api.nvim_set_hl(0, "NormalNC", { bg = wezterm_bg })
		vim.g.neovide_opacity = 0.95
	else
		vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
		vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
		--vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
	end
end

ColorMyPencils()
