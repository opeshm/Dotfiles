-- Main Hyprland Lua config for Hyprland 0.55+.
-- See https://wiki.hypr.land/Configuring/Start/

local programs = require("lua.programs")

require("lua.monitors")
require("lua.env")
require("lua.permissions")
require("lua.lookandfeel")
require("lua.inputs")
require("lua.autostart")(programs)
require("lua.keybindings")(programs)
require("lua.windows")
