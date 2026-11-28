local wezterm = require('wezterm')
local platform = require('utils.platform')

local size = platform.is_mac and 14 or 16
local font = {
	name = 'Maple Mono Normal NF CN',
	size = size,
	settings = {
		weight = 'Regular',
		style = 'Normal',
	},
}

return {
	-- Fallback chain: the primary Maple Mono NF CN does NOT contain the newer
	-- Nerd Font v3 glyphs (U+F0xxx / plane-1) used by the tab-status config
	-- (nf.md_numeric_*_box_multiple etc.). Without a fallback, WezTerm pops up
	-- "No fonts contain glyphs for these codepoints" on every render.
	-- JetBrainsMono Nerd Font covers all those icon codepoints; Noto Color Emoji
	-- covers emoji (e.g. 🔭); Noto Sans CJK covers Han glyphs.
	font = wezterm.font_with_fallback({
		{ family = font.name, style = font.settings.style, weight = font.settings.weight },
		{ family = 'JetBrainsMono Nerd Font' }, -- Nerd Font v3 icons (U+F0xxx / plane-1)
		{ family = 'Noto Color Emoji' },        -- emoji fallback
		{ family = 'Noto Sans CJK SC' },        -- CJK / Han fallback
	}),
	font_size = font.size,

	-- Suppress the missing-glyph dialog entirely as a last line of defense:
	-- even with fallbacks, a few rare codepoints (e.g. U+1FB45) have no font
	-- anywhere on the system; placeholder glyphs are shown instead.
	warn_about_missing_glyphs = false,

	--ref: https://wezfurlong.org/wezterm/config/lua/config/freetype_pcf_long_family_names.html#why-doesnt-wezterm-use-the-distro-freetype-or-match-its-configuration
	-- freetype_load_target = 'Normal', ---@type 'Normal'|'Light'|'Mono'|'HorizontalLcd'
	-- freetype_render_target = 'Normal', ---@type 'Normal'|'Light'|'Mono'|'HorizontalLcd'
}
