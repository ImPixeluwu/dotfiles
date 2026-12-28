-- Autostart (exec-once)
hl.on("hyprland.start", function()
    -- Shell
    hl.exec_cmd("noctalia")

    -- Keyring and auth
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")

    -- Clipboard history
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Auto delete trash 30 days old
    hl.exec_cmd("trash-empty 30")

    -- Cursors
    hl.exec_cmd("hyprctl setcursor miku-cursor-linux 24")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme 'miku-cursor-linux'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-size 24")

    -- Location provider and night light
    hl.exec_cmd("/usr/lib/geoclue-2.0/demos/agent")
    hl.exec_cmd("sleep 1 && gammastep")

    -- Forward bluetooth media commands to MPRIS
    hl.exec_cmd("mpris-proxy")

    -- Resize and move windows based on matches (e.g. pip)
    hl.exec_cmd("caelestia resizer -d")

    -- Start caelestia shell
    hl.exec_cmd("caelestia shell -d")

    -- Apps
    hl.exec_cmd("flatpak run com.rtosta.zapzap")
end)

-- 120 Hz on AC, 60 Hz on battery. udev only covers plugging/unplugging, and
-- monitors.lua sets 60 Hz on every start and reload, so apply it here too.
local function ac_refresh()
    hl.exec_cmd("/usr/local/bin/ac_refresh.sh")
end
hl.on("hyprland.start", ac_refresh)
hl.on("config.reloaded", ac_refresh)
