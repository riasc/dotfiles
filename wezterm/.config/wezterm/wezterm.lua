local wezterm = require 'wezterm'
local c = wezterm.config_builder()

c.font = wezterm.font 'JetBrainsMono Nerd Font'
c.font_size = 14
c.color_scheme = 'Catppuccin Mocha'
c.hide_tab_bar_if_only_one_tab = true   -- zellij owns tabs
c.use_fancy_tab_bar = false
c.window_decorations = 'RESIZE'
c.window_padding = { left = 4, right = 4, top = 4, bottom = 4 }
c.default_prog = { '/opt/homebrew/bin/fish', '-l' }
c.macos_option_as_alt = 'Both'          -- needed for zellij Alt+ shortcuts

return c
