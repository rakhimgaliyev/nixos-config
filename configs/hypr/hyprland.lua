-- Hyprland config for this host (Lua format, Hyprland >= 0.57)

local mod         = "SUPER"
local terminal    = "ghostty"
local menu        = "sh -lc 'pgrep -x wofi >/dev/null && pkill -x wofi || wofi --show drun'"
local fileManager = "thunar"

------------------
---- MONITORS ----
------------------

hl.monitor({
    output   = "",
    mode     = "3840x2160@144",
    position = "auto",
    scale    = 1,
})

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("sh -lc 'wallpaper-runner --video \"$HOME/.config/wallpapers/wallpaper.mp4\" --monitor auto'")
    hl.exec_cmd("firefox",  { workspace = "1 silent" })
    hl.exec_cmd("Telegram", { workspace = "4 silent" })
    hl.exec_cmd("ghostty",  { workspace = "5 silent" })
    hl.exec_cmd("steam",    { workspace = "name:S silent" })
end)

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    input = {
        kb_layout     = "us,ru",
        kb_options    = "grp:alt_shift_toggle",
        repeat_rate   = 50,
        repeat_delay  = 200,
        accel_profile = "flat",
        follow_mouse  = 1,
        sensitivity   = 1,
        touchpad = {
            natural_scroll = false,
        },
    },

    general = {
        gaps_in     = 5,
        gaps_out    = 12,
        border_size = 2,
        col = {
            active_border   = { colors = { "rgba(58a6ffff)", "rgba(7ee787ff)" }, angle = 45 },
            inactive_border = "rgba(2b3340cc)",
        },
        layout        = "dwindle",
        allow_tearing = false,
    },

    decoration = {
        rounding = 6,
        blur = {
            enabled = false,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        disable_hyprland_logo = true,
    },
})

----------------------
---- WINDOW RULES ----
----------------------

hl.window_rule({
    name      = "steam-to-workspace-S",
    match     = { class = "^(steam|Steam|steamwebhelper)$" },
    workspace = "name:S silent",
})

hl.window_rule({
    name      = "steam-initial-to-workspace-S",
    match     = { initial_class = "^(steam|Steam|steamwebhelper)$" },
    workspace = "name:S silent",
})

---------------------
---- KEYBINDINGS ----
---------------------

local function bind(keys, dispatcher, opts)
    hl.bind(mod .. " + " .. keys, dispatcher, opts)
end

bind("Return",    hl.dsp.exec_cmd(terminal))
bind("R",         hl.dsp.exec_cmd(menu))
bind("O",         hl.dsp.exec_cmd(fileManager))
bind("Q",         hl.dsp.window.close())
bind("L",         hl.dsp.exec_cmd("hyprlock"))
bind("K",         hl.dsp.window.fullscreen({ mode = "maximized" }))
bind("SHIFT + L", hl.dsp.window.float({ action = "toggle" }))
bind("P",         hl.dsp.window.pseudo())
bind("J",         hl.dsp.layout("togglesplit"))

bind("left",  hl.dsp.focus({ direction = "left" }))
bind("right", hl.dsp.focus({ direction = "right" }))
bind("up",    hl.dsp.focus({ direction = "up" }))
bind("down",  hl.dsp.focus({ direction = "down" }))

bind("ALT + 3", hl.dsp.exec_cmd("$HOME/.local/bin/mac-capture screenshot-full"))
bind("ALT + 4", hl.dsp.exec_cmd("$HOME/.local/bin/mac-capture screenshot-area"))
bind("ALT + 5", hl.dsp.exec_cmd("$HOME/.local/bin/mac-capture menu"))

-- Numbered workspaces: mod + [0-9], move window: mod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10
    bind(tostring(key),              hl.dsp.focus({ workspace = i }))
    bind("SHIFT + " .. tostring(key), hl.dsp.window.move({ workspace = i }))
end

-- Named workspaces on letters
for _, letter in ipairs({ "A", "S", "D", "E", "F", "G", "T", "Z", "X", "C", "V", "B", "N", "M" }) do
    bind(letter,              hl.dsp.focus({ workspace = "name:" .. letter }))
    bind("SHIFT + " .. letter, hl.dsp.window.move({ workspace = "name:" .. letter }))
end
