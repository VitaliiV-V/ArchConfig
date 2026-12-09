-- Monitors
hl.monitor({
    output = "eDP-1",
    mode = "1920x1080@144",
    position = "0x0",
    scale = 1,
    disabled = true, -- Set to false to use the laptop display.
})
hl.monitor({ output = "DP-3", mode = "1920x1080@60", position = "1920x0", scale = 1 })

-- Session
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("SAL_USE_VCLPLUGIN", "gtk3")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

local terminal = "kitty"
local file_manager = "dolphin"
local menu = "rofi -show drun -show-icons -theme ~/.config/rofi/themes/"

hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("waybar")
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("snappy-switcher --daemon")
    hl.exec_cmd(terminal .. " --class dropdown")
    hl.exec_cmd("sleep 2 && hyprctl reload")
    hl.exec_cmd("nwg-dock-hyprland -p bottom -l bottom -x -i 54 -a center -g dropdown -nolauncher")
end)

-- Appearance and input
hl.config({
    general = {
        layout = "dwindle",
        gaps_in = 5,
        gaps_out = { top = 0, right = 3, bottom = 2, left = 3 },
        border_size = 0,
        col = {
            active_border = "rgba(255,255,255,0.25)",
            inactive_border = "rgba(232724ff)",
        },
        resize_on_border = true,
    },
    decoration = {
        rounding = 10,
        rounding_power = 5,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = { enabled = true, range = 4, render_power = 3, color = "rgba(1a1a1aee)" },
        blur = {
            enabled = true,
            size = 12,
            passes = 3,
            vibrancy = 0.1696,
            new_optimizations = true,
            ignore_opacity = false,
            xray = false,
        },
    },
    animations = { enabled = true },
    dwindle = { force_split = 0, preserve_split = false },
    misc = { force_default_wallpaper = -1, disable_hyprland_logo = false },
    xwayland = { force_zero_scaling = true },
    cursor = { no_warps = true, no_hardware_cursors = 1 },
    input = {
        kb_layout = "us,ru",
        kb_options = "grp:alt_shift_toggle",
        follow_mouse = 1,
        accel_profile = "flat",
        sensitivity = -0.3,
        scroll_factor = 0.9,
        touchpad = { natural_scroll = true, disable_while_typing = false },
    },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.device({
    name = "msnb0001:00-06cb:7e7e-touchpad",
    region_size = { 1920, 0 },
    sensitivity = 1.0,
})
hl.device({
    name = "opentabletdriver-virtual-artist-tablet",
    output = "HDMI-A-1",
    region_position = { 0, 0 },
    region_size = { 1920, 1080 },
    sensitivity = -1,
})

-- Animations
local function bezier(name, x1, y1, x2, y2)
    hl.curve(name, { type = "bezier", points = { { x1, y1 }, { x2, y2 } } })
end

bezier("easeOutQuint", 0.23, 1, 0.32, 1)
bezier("easeInOutCubic", 0.65, 0.05, 0.36, 1)
bezier("linear", 0, 0, 1, 1)
bezier("almostLinear", 0.5, 0.5, 0.75, 1)
bezier("quick", 0.15, 0, 0.1, 1)
bezier("overshot", 0.05, 0.9, 0.1, 1.1)

local function animate(leaf, speed, curve, style)
    hl.animation({ leaf = leaf, enabled = true, speed = speed, bezier = curve, style = style })
end

animate("global", 10, "default")
animate("border", 5.39, "easeOutQuint")
animate("windows", 4.79, "overshot", "popin 83%")
animate("windowsIn", 4.1, "overshot", "popin 83%")
animate("windowsOut", 1.49, "easeOutQuint", "popin 83%")
animate("fadeIn", 1.73, "almostLinear")
animate("fadeOut", 1.46, "almostLinear")
animate("fade", 3.03, "quick")
animate("layers", 3.81, "easeOutQuint")
animate("layersIn", 4, "easeOutQuint", "fade")
animate("layersOut", 1.5, "linear", "fade")
animate("fadeLayersIn", 1.79, "almostLinear")
animate("fadeLayersOut", 1.39, "almostLinear")
animate("workspaces", 2.94, "easeInOutCubic", "slide")
animate("workspacesIn", 2.21, "easeInOutCubic", "slide")
animate("workspacesOut", 2.94, "easeInOutCubic", "slide")
animate("zoomFactor", 7, "quick")
animate("specialWorkspace", 3, "quick", "slidefadevert -50%")

-- Window rules
hl.window_rule({ match = { class = "^(nm-connection-editor)$" }, float = true, move = { 1315, 35 } })
hl.window_rule({ match = { class = "^(org.pulseaudio.pavucontrol)$" }, float = true, move = { 1415, 35 } })
hl.window_rule({
    match = { class = "^(Calculator.Skia.Gtk)$" },
    float = true, size = { 350, 550 }, move = { 1415, 100 },
})
hl.window_rule({
    match = { title = "^(Media viewer)$" },
    float = true, size = { 1920, 1024 }, move = { 0, 0 },
    rounding = 10, border_size = 0,
})
hl.window_rule({
    match = { class = "^(QCalendar)$" },
    float = true, move = { 1510, 35 }, border_size = 0, opacity = "0.7",
})
hl.window_rule({
    match = { class = "^(dropdown)$" },
    workspace = "special:dropdown silent",
    float = true, size = { 1920, 480 }, move = { 0, 0 },
    border_size = 0, rounding = 0,
})
hl.window_rule({
    match = { class = "^(org.kde.dolphin)$" },
    float = true, size = { 920, 480 }, move = { 500, 300 },
})

-- Keyboard and mouse
local dsp = hl.dsp
local function bind_exec(keys, command, flags)
    hl.bind(keys, dsp.exec_cmd(command), flags or {})
end

bind_exec("ALT + Return", terminal)
bind_exec("ALT + E", file_manager)
bind_exec("ALT + space", menu .. "penis.rasi")
bind_exec("ALT + W", menu .. "theme.rasi")
bind_exec("SUPER + space", "cliphist list | rofi -dmenu -theme ~/.config/rofi/themes/penis.rasi | cliphist decode | wl-copy")
bind_exec("SHIFT + Print", "grim - | wl-copy")
bind_exec("Print", [[grim -g "$(slurp)" - | wl-copy]])
bind_exec("ALT + Tab", "snappy-switcher next")
bind_exec("ALT + CTRL + Tab", "snappy-switcher prev")
bind_exec("ALT + T", "Telegram")
bind_exec("ALT + A", "code")
bind_exec("ALT + P", "pycharm")
bind_exec("ALT + G", "uno-calculator")
bind_exec("ALT + J", "yandex-music")
bind_exec("ALT + N", "swaync-client -t -sw")
bind_exec("ALT + L", "hyprlock")
bind_exec("ALT + C", "wtype -M ctrl c")

hl.bind("ALT + Q", function()
    local window = hl.get_active_window()
    if window and window.class ~= "dropdown" then
        hl.dispatch(dsp.window.close())
    end
end)
hl.bind("SUPER + V", dsp.window.float({ action = "toggle" }))
hl.bind("ALT + D", dsp.window.pseudo())
hl.bind("ALT + grave", dsp.workspace.toggle_special("dropdown"))
hl.bind("SUPER + mouse:272", dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", dsp.window.resize(), { mouse = true })

for _, direction in ipairs({ "left", "right", "up", "down" }) do
    hl.bind("ALT + " .. direction, dsp.focus({ direction = direction }))
end
hl.bind("ALT + CTRL + left", dsp.workspace.move({ monitor = "l" }))
hl.bind("ALT + CTRL + right", dsp.workspace.move({ monitor = "r" }))
hl.bind("SUPER + mouse_down", dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + mouse_up", dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + SHIFT + left", dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + SHIFT + right", dsp.focus({ workspace = "e+1" }))

for id = 1, 10 do
    local key = tostring(id % 10)
    hl.bind("SUPER + " .. key, dsp.focus({ workspace = id }))
    hl.bind("SUPER + SHIFT + " .. key, dsp.window.move({ workspace = id, follow = true }))
end

-- Open the lowest unused positive workspace.
hl.bind("ALT + M", function()
    local used = {}
    for _, workspace in ipairs(hl.get_workspaces()) do
        used[workspace.id] = true
    end
    local id = 1
    while used[id] do
        id = id + 1
    end
    hl.dispatch(dsp.focus({ workspace = id }))
end)

local locked_repeat = { locked = true, repeating = true }
local locked = { locked = true }
bind_exec("XF86MonBrightnessUp", "brightnessctl -e4 -n2 set 5%+", locked_repeat)
bind_exec("XF86MonBrightnessDown", "brightnessctl -e4 -n2 set 5%-", locked_repeat)
bind_exec("XF86AudioRaiseVolume", "playerctl next", locked_repeat)
bind_exec("XF86AudioLowerVolume", "playerctl previous", locked_repeat)
bind_exec("XF86AudioMicMute", "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle", locked_repeat)
bind_exec("XF86AudioMute", "playerctl play-pause", locked_repeat)
bind_exec("XF86AudioNext", "playerctl next", locked)
bind_exec("XF86AudioPause", "playerctl play-pause", locked)
bind_exec("XF86AudioPlay", "playerctl play-pause", locked)
bind_exec("XF86AudioPrev", "playerctl previous", locked)
bind_exec("Pause", "playerctl play-pause", locked)
