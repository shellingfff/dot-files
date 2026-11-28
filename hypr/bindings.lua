-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Open the Omarchy menu with SUPER + D.
o.bind("SUPER + D", "Omarchy menu", { menu = "root" })

-- Focus windows vim-style with SUPER + HJKL.
o.rebind("SUPER + H", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.rebind("SUPER + J", "Focus on below window", hl.dsp.focus({ direction = "d" }))
o.rebind("SUPER + K", "Focus on above window", hl.dsp.focus({ direction = "u" }))
o.rebind("SUPER + L", "Focus on right window", hl.dsp.focus({ direction = "r" }))

-- Lock the system with SUPER + O instead of SUPER + CTRL + L.
o.rebind("SUPER + O", "Lock system", "omarchy-system-lock")

-- Toggle maximization instead of fullscreen with SUPER + F.
o.rebind("SUPER + F", "Maximize window", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))

-- Move windows vim-style with SUPER + SHIFT + HJKL.
o.rebind("SUPER + SHIFT + H", "Move window left", hl.dsp.window.move({ direction = "left" }))
o.rebind("SUPER + SHIFT + J", "Move window down", hl.dsp.window.move({ direction = "down" }))
o.rebind("SUPER + SHIFT + K", "Move window up", hl.dsp.window.move({ direction = "up" }))
o.rebind("SUPER + SHIFT + L", "Move window right", hl.dsp.window.move({ direction = "right" }))

-- Resize windows in 30-pixel steps with SUPER + CTRL + HJKL.
o.rebind("SUPER + CTRL + H", "Shrink window width", hl.dsp.window.resize({ x = -30, y = 0, relative = true }))
o.rebind("SUPER + CTRL + J", "Grow window height", hl.dsp.window.resize({ x = 0, y = 30, relative = true }))
o.rebind("SUPER + CTRL + K", "Shrink window height", hl.dsp.window.resize({ x = 0, y = -30, relative = true }))
o.rebind("SUPER + CTRL + L", "Grow window width", hl.dsp.window.resize({ x = 30, y = 0, relative = true }))

-- Add a new binding.
-- Switch to the previous/next workspace with SUPER + brackets.
o.bind("SUPER + bracketleft", "Previous workspace", hl.dsp.focus({ workspace = "r-1" }))
o.bind("SUPER + bracketright", "Next workspace", hl.dsp.focus({ workspace = "r+1" }))

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })


hl.bind( "SUPER + P", hl.dsp.exec_cmd(
  "sh -c 'grim -g \"$(slurp)\" - | satty --filename - --output-filename \"$HOME/Pictures/Screenshots/satty-$(date +%Y%m%d-%H%M%S).png\"'"
))

