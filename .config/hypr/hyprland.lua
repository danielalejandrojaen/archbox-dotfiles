-- archbox Hyprland config (Lua, Hyprland 0.57+)
-- Framework 13 Pro version: single laptop screen, Intel graphics

---- MONITOR ----
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

---- ENVIRONMENT ----
hl.env("XCURSOR_SIZE", "24")
hl.env("XDG_SESSION_TYPE", "wayland")

---- AUTOSTART ----
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("/usr/lib/xdg-desktop-portal-hyprland")
    hl.exec_cmd("dunst")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("sleep 1 && awww img -o eDP-1 ~/Pictures/wallpapers/retro_city.gif")
    hl.exec_cmd("sleep 2 && ~/.config/hypr/scripts/wallrotate.sh")
    hl.exec_cmd("sleep 3 && ~/.config/hypr/scripts/dashboard.sh")
end)

---- LOOK AND FEEL ----
hl.config({
    input = {
        kb_layout    = "us",
        follow_mouse = 1,
        sensitivity  = 0,
        touchpad     = { natural_scroll = false },
    },
    general = {
        gaps_in     = 5,
        gaps_out    = 10,
        border_size = 2,
        col = {
            active_border   = { colors = { "rgba(cba6f7ee)", "rgba(b4befeee)" }, angle = 45 },
            inactive_border = "rgba(45475aaa)",
        },
        layout = "dwindle",
    },
    decoration = { rounding = 5 },
    animations = { enabled = true },
    dwindle    = { preserve_split = true },
})

-- three-finger swipe between workspaces
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

---- KEYBINDS ----
local mainMod = "SUPER"

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("wofi --show drun"))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("~/.config/hypr/scripts/dashboard.sh"))
hl.bind("Prior", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))

-- fullscreen
hl.bind(mainMod .. " + F",         hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "maximized" }))

-- focus, move, resize with arrows
for _, dir in ipairs({ "left", "right", "up", "down" }) do
    hl.bind(mainMod .. " + " .. dir,           hl.dsp.focus({ direction = dir }))
    hl.bind(mainMod .. " + SHIFT + " .. dir,   hl.dsp.window.move({ direction = dir }))
end
hl.bind(mainMod .. " + CTRL + left",  hl.dsp.window.resize({ x = -40, y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.resize({ x = 40,  y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + up",    hl.dsp.window.resize({ x = 0,   y = -40, relative = true }), { repeating = true })
hl.bind(mainMod .. " + CTRL + down",  hl.dsp.window.resize({ x = 0,   y = 40,  relative = true }), { repeating = true })

-- mouse drag to move/resize
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- monitors (for when you plug in an external display)
hl.bind(mainMod .. " + comma",          hl.dsp.focus({ monitor = "l" }))
hl.bind(mainMod .. " + period",         hl.dsp.focus({ monitor = "r" }))
hl.bind(mainMod .. " + SHIFT + comma",  hl.dsp.window.move({ monitor = "l" }))
hl.bind(mainMod .. " + SHIFT + period", hl.dsp.window.move({ monitor = "r" }))

-- cycle windows
hl.bind(mainMod .. " + Tab", hl.dsp.window.cycle_next())
hl.bind("ALT + Tab",         hl.dsp.window.cycle_next())

-- scratchpad
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- workspaces 1-9
for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- laptop keys: volume and brightness
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl s 5%+"),                            { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 5%-"),                            { locked = true, repeating = true })

---- DASHBOARD WINDOW RULES (workspace 1) ----
hl.window_rule({ name = "dash-all", match = { class = "^(dash-.*)$" }, workspace = "1", opacity = "0.85", float = true })
hl.window_rule({ name = "dash-fetch",  match = { class = "^(dash-fetch)$" },  size = "700 480", move = "40 60" })
hl.window_rule({ name = "dash-matrix", match = { class = "^(dash-matrix)$" }, size = "130 480", move = "780 60" })
hl.window_rule({ name = "dash-btop",   match = { class = "^(dash-btop)$" },   size = "900 620", move = "960 60" })
hl.window_rule({ name = "dash-anim",   match = { class = "^(dash-anim)$" },   size = "860 420", move = "40 580" })
hl.window_rule({ name = "dash-cava",   match = { class = "^(dash-cava)$" },   size = "900 340", move = "960 720" })
