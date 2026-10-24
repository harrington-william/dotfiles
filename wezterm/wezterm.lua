local wezterm = require("wezterm")
local config = wezterm.config_builder()

local is_windows = wezterm.target_triple:find("windows") ~= nil
local is_mac = wezterm.target_triple:find("apple") ~= nil

if is_mac then
	config.macos_window_background_blur = 22
end

if is_windows then
	config.default_prog = { "pwsh.exe", "-NoLogo" }
	config.win32_system_backdrop = "Acrylic"
end

config.font = wezterm.font("MesloLGS NF", { weight = "Medium" })
config.font_size = 14
config.cell_width = 1.1
config.line_height = 1.5
config.color_scheme = "rose-pine-moon"

config.window_background_opacity = 0.9
config.window_decorations = "RESIZE"
config.window_padding = { left = 12, right = 12, top = 12, bottom = 8 }

-- Tab bar
config.use_fancy_tab_bar = false
config.enable_tab_bar = false
config.hide_tab_bar_if_only_one_tab = false
config.tab_max_width = 1000
config.show_new_tab_button_in_tab_bar = false
config.colors = {
	foreground = "#e0def4",
	background = "#232136",
	cursor_bg = "#c26bc7",
	cursor_border = "#c26bc7",
	cursor_fg = "#232136",
	selection_bg = "#393552",
	selection_fg = "#e0def4",
	tab_bar = {
		background = "rgba(27,25,41,0.9)",
		inactive_tab_edge = "rgba(27,25,41,0.9)",
		active_tab = { bg_color = "rgba(35,33,54,0.9)", fg_color = "#e0def4" },
		inactive_tab = { bg_color = "rgba(27,25,41,0.9)", fg_color = "#6e6a86" },
		inactive_tab_hover = { bg_color = "rgba(42,39,63,0.9)", fg_color = "#e0def4" },
		new_tab = { bg_color = "rgba(27,25,41,0.9)", fg_color = "#6e6a86" },
		new_tab_hover = { bg_color = "rgba(42,39,63,0.9)", fg_color = "#e0def4" },
	},
}

-- Tab style
-- Title in the middle
wezterm.on("format-tab-title", function(tab, tabs, panes, cfg, hover, max_width)
	local pane = tab.active_pane
	local home = os.getenv("HOME") or ""
	local cwd = pane.current_working_dir
	local path = cwd and cwd.file_path or ""
	path = path:gsub("/$", "")
	if path == home then
		path = "~"
	elseif path:sub(1, #home + 1) == home .. "/" then
		path = "~" .. path:sub(#home + 1)
	end
	local proc = (pane.foreground_process_name or ""):match("([^/]+)$") or ""
	if proc == "zsh" or proc == "bash" then
		proc = "-" .. proc
	end
	local title = tab.tab_title
	if not title or #title == 0 then
		local name = path
		if path ~= "~" then
			name = path:match("([^/]+)$") or path
		end
		title = string.format("%s (%s)", name ~= "" and name or pane.title, proc)
	end

	local icon = "  " .. wezterm.nerdfonts.cod_terminal
	local dot = pane.has_unseen_output and "● " or ""
	local cmd = "⌘" .. (tab.tab_index + 1) .. "  "
	-- The last tab absorbs 4 columns unused at the right edge
	local extra = (tab.tab_index == #tabs - 1) and 4 or 0
	local total = max_width + extra
	local mid = math.max(4, total - wezterm.column_width(icon) - wezterm.column_width(dot .. cmd))
	title = wezterm.truncate_right(title, mid - 2)
	local pad = math.max(0, mid - wezterm.column_width(title))
	local left = math.floor(pad / 2)

	local bar_bg = "rgba(27,25,41,0.9)"
	local bg = bar_bg
	if tab.is_active then
		bg = "rgba(35,33,54,0.9)"
	elseif hover then
		bg = "rgba(42,39,63,0.9)"
	end
	local fg = (tab.is_active or hover) and "#908caa" or "#6e6a86"

	return {
		{ Background = { Color = bg } },
		{ Foreground = { Color = fg } },
		{ Text = icon .. string.rep(" ", left) .. title .. string.rep(" ", pad - left) },
		{ Foreground = { Color = "#3e8fb0" } },
		{ Text = dot },
		{ Foreground = { Color = fg } },
		{ Text = cmd },
	}
end)

config.send_composed_key_when_left_alt_is_pressed = false

return config
