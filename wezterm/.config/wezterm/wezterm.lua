local wezterm = require 'wezterm'
local c = wezterm.config_builder()

c.font = wezterm.font 'JetBrainsMono Nerd Font'
c.font_size = 14
c.color_scheme = 'Zenburn'
c.hide_tab_bar_if_only_one_tab = true   -- zellij owns tabs
c.use_fancy_tab_bar = false
c.window_decorations = 'TITLE | RESIZE'
c.window_padding = { left = 4, right = 4, top = 4, bottom = 4 }
-- GUI apps often lack brew in PATH, so look for fish in the usual places
local function find_fish()
  for _, p in ipairs { '/opt/homebrew/bin/fish', '/home/linuxbrew/.linuxbrew/bin/fish', '/usr/local/bin/fish', '/usr/bin/fish' } do
    local f = io.open(p, 'r')
    if f then f:close() return p end
  end
  return 'fish'
end
c.default_prog = { find_fish(), '-l' }
-- macOS: left Option = Alt (zellij shortcuts); right Option still types @ | [ ] { } ~
c.send_composed_key_when_left_alt_is_pressed = false
c.send_composed_key_when_right_alt_is_pressed = true

return c
