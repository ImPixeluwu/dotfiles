local v = require("variables")

-- ######## Window rules ########
hl.window_rule({ match = { fullscreen = false }, opacity = v.windowOpacity .. " override" })
--hl.window_rule({ match = { fullscreen_state_client = 1 }, border_size = 0 })
hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, border_size = 2 })
hl.window_rule({ match = { float = false, workspace = "f[1]" },   border_size = 2 })

-- Ignore maximize requests from apps (kitty opens maximized otherwise); Super+F / Super+D still work
hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

-- They use native transparency or we want them opaque
hl.window_rule({ match = { class = "foot|equibop|org\\.quickshell|imv|swappy" }, opaque = true })
-- Center all floating windows (not xwayland cause popups)
hl.window_rule({ match = { float = true, xwayland = false }, center = true })

-- Float
local floating = {
    "guifetch", -- FlafyDev/guifetch
    "yad",
    "zenity",
    "wev",
    "org\\.gnome\\.FileRoller",
    "file-roller", -- WHY IS THERE TWOOOOOOOOOOOOOOOO
    "blueman-manager",
    "com\\.github\\.GradienceTeam\\.Gradience",
    "feh",
    "imv",
    "system-config-printer",
    "org\\.quickshell",
}
for _, class in ipairs(floating) do
    hl.window_rule({ match = { class = class }, float = true })
end

-- Float, resize and center
hl.window_rule({ match = { class = "foot", title = "nmtui" },                          float = true, size = "60% 70%", center = true })
hl.window_rule({ match = { class = "org\\.gnome\\.Settings" },                         float = true, size = "70% 80%", center = true })
hl.window_rule({ match = { class = "org\\.pulseaudio\\.pavucontrol|yad-icon-browser" }, float = true, size = "60% 70%", center = true })
hl.window_rule({ match = { class = "nwg-look" },                                       float = true, size = "50% 60%", center = true })

-- Special workspaces
hl.window_rule({ match = { class = "btop" }, workspace = "special:sysmon" })
hl.window_rule({ match = { class = "feishin|Spotify|Supersonic|Cider|com.github.th_ch.youtube_music" }, workspace = "special:music" })
hl.window_rule({ match = { initial_title = "Spotify( Free)?" }, workspace = "special:music" }) -- Spotify wayland, it has no class for some reason
hl.window_rule({ match = { class = "discord|equibop|vesktop|whatsapp" }, workspace = "special:communication" })
hl.window_rule({ match = { class = "Todoist" }, workspace = "special:todo" })

-- Dialogs
local dialogs = {
    "(Select|Open)( a)? (File|Folder)(s)?",
    "File (Operation|Upload)( Progress)?",
    ".* Properties",
    "Export Image as PNG",
    "GIMP Crash Debug",
    "Save As",
    "Library",
}
for _, title in ipairs(dialogs) do
    hl.window_rule({ match = { title = title }, float = true })
end

-- Picture in picture (resize and move done via script)
hl.window_rule({
    match             = { title = "Picture(-| )in(-| )[Pp]icture" },
    move              = "100%-w-2% 100%-w-3%", -- Initial move so window doesn't shoot across the screen from the center
    keep_aspect_ratio = true,
    float             = true,
    pin               = true,
})

-- Creative software
hl.window_rule({ match = { class = "krita|gimp|inkscape|darktable|resolve|kdenlive|shotcut|blender|godot" }, opaque = true })

-- Ueberzugpp
hl.window_rule({ match = { class = "^(ueberzugpp_.*)$" }, float = true, no_initial_focus = true })

-- Steam
hl.window_rule({ match = { class = "steam" }, rounding = 10 })
hl.window_rule({ match = { title = "Friends List", class = "steam" }, float = true })
hl.window_rule({ match = { class = "steam_app_[0-9]+" }, immediate = true, idle_inhibit = "always" }) -- Allow tearing and always idle inhibit for steam games

-- ATLauncher console
hl.window_rule({ match = { class = "com-atlauncher-App", title = "ATLauncher Console" }, float = true })

-- Autodesk Fusion 360
hl.window_rule({ match = { title = "Fusion360|(Marking Menu)", class = "fusion360\\.exe" }, no_blur = true })

-- Ugh xwayland popups
hl.window_rule({ match = { xwayland = true, title = "win[0-9]+" }, no_dim = true, no_shadow = true, rounding = 10 })

-- ######## Workspace rules ########
--hl.workspace_rule({ workspace = "w[tv1]s[false]", gaps_out = v.singleWindowGapsOut })
--hl.workspace_rule({ workspace = "f[1]s[false]",   gaps_out = v.singleWindowGapsOut })
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })

-- ######## Layer rules ########
hl.layer_rule({ match = { namespace = "hyprpicker" },     animation = "fade" }) -- Colour picker out animation
hl.layer_rule({ match = { namespace = "logout_dialog" },  animation = "fade" }) -- wlogout
hl.layer_rule({ match = { namespace = "selection" },      animation = "fade" }) -- slurp
hl.layer_rule({ match = { namespace = "wayfreeze" },      animation = "fade" })

-- Fuzzel
hl.layer_rule({ match = { namespace = "launcher" }, animation = "popin 80%", blur = true })

-- Shell
hl.layer_rule({ match = { namespace = "caelestia-(border-exclusion|area-picker)" }, no_anim = true })
hl.layer_rule({ match = { namespace = "caelestia-(drawers|background)" }, animation = "fade" })
hl.layer_rule({ match = { namespace = "caelestia-drawers" }, blur = true, ignore_alpha = 0.57 })
