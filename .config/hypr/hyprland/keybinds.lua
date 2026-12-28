local v = require("variables")

local ipc = "noctalia msg"

-- Replaces scripts/wsaction.fish: workspaces are grouped in blocks of 10
local function wsaction(dsp, ws, group)
    return function()
        local active = hl.get_active_workspace()
        local id = active and active.id or 1
        local target
        if group then
            -- Move to group
            target = (ws - 1) * 10 + id % 10
        else
            -- Move to ws in group
            target = math.floor((id - 1) / 10) * 10 + ws
        end
        if dsp == "workspace" then
            hl.dispatch(hl.dsp.focus({ workspace = target }))
        else
            hl.dispatch(hl.dsp.window.move({ workspace = target }))
        end
    end
end

-- 1.Core binds
hl.bind("SUPER + Super_L", hl.dsp.exec_cmd(ipc .. " panel-toggle launcher"), { release = true }) -- Toggle launcher
hl.bind("SUPER + S", hl.dsp.exec_cmd(ipc .. " panel-toggle control-center"))                      -- Toggle control center
hl.bind("SUPER + period", hl.dsp.exec_cmd(ipc .. " settings-toggle"))                      -- Toggle settings
hl.bind("SUPER + SHIFT + L", hl.dsp.exec_cmd("systemctl suspend-then-hibernate"))          -- Sleep

for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0

    -- 2.Go to workspace #
    hl.bind(v.kbGoToWs .. " + " .. key, wsaction("workspace", i))
    -- Go to workspace group # (not working in the old config either)
    hl.bind(v.kbGoToWsGroup .. " + " .. key, wsaction("workspace", i, true))

    -- 4.Move window to workspace #
    hl.bind(v.kbMoveWinToWs .. " + " .. key, wsaction("movetoworkspace", i))
    -- Move window to workspace group # (not working in the old config either)
    hl.bind(v.kbMoveWinToWsGroup .. " + " .. key, wsaction("movetoworkspace", i, true))
end

-- 3.Go to workspace -1/+1
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "-1" }))                         -- Go to previous workspace
hl.bind("SUPER + mouse_up",   hl.dsp.focus({ workspace = "+1" }))                         -- Go to next workspace
hl.bind("CTRL + SUPER + left",  hl.dsp.focus({ workspace = "-1" }), { repeating = true }) -- Go to previous workspace
hl.bind("CTRL + SUPER + right", hl.dsp.focus({ workspace = "+1" }), { repeating = true }) -- Go to next workspace
hl.bind("SUPER + Page_Up",   hl.dsp.focus({ workspace = "-1" }), { repeating = true })    -- Go to previous workspace
hl.bind("SUPER + Page_Down", hl.dsp.focus({ workspace = "+1" }), { repeating = true })    -- Go to next workspace

-- Go to workspace group -1/+1 (not working in the old config either)
hl.bind("CTRL + SUPER + mouse_down", hl.dsp.focus({ workspace = "-10" }))
hl.bind("CTRL + SUPER + mouse_up",   hl.dsp.focus({ workspace = "+10" }))

-- Toggle special workspace
--hl.bind("SUPER + S", hl.dsp.exec_cmd("caelestia toggle specialws"))

-- 5.Move window to workspace -1/+1
hl.bind("SUPER + ALT + Page_Up",   hl.dsp.window.move({ workspace = "-1" }), { repeating = true })
hl.bind("SUPER + ALT + Page_Down", hl.dsp.window.move({ workspace = "+1" }), { repeating = true })
hl.bind("SUPER + ALT + mouse_down", hl.dsp.window.move({ workspace = "-1" }))
hl.bind("SUPER + ALT + mouse_up",   hl.dsp.window.move({ workspace = "+1" }))
hl.bind("CTRL + SUPER + SHIFT + right", hl.dsp.window.move({ workspace = "+1" }), { repeating = true })
hl.bind("CTRL + SUPER + SHIFT + left",  hl.dsp.window.move({ workspace = "-1" }), { repeating = true })

-- Move window to/from special workspace
hl.bind("CTRL + SUPER + SHIFT + up",   hl.dsp.window.move({ workspace = "special:special" }))
hl.bind("CTRL + SUPER + SHIFT + down", hl.dsp.window.move({ workspace = "e+0" }))
hl.bind("SUPER + ALT + S",             hl.dsp.window.move({ workspace = "special:special" }))

-- 6.Window groups
hl.bind("ALT + Tab",                hl.dsp.window.cycle_next(),                { repeating = true }) -- Cycle next
hl.bind("SHIFT + ALT + Tab",        hl.dsp.window.cycle_next({ next = false }), { repeating = true }) -- Cycle previous
hl.bind("CTRL + ALT + Tab",         hl.dsp.group.next(),                       { repeating = true }) -- Change group active forward
hl.bind("CTRL + SHIFT + ALT + Tab", hl.dsp.group.prev(),                       { repeating = true }) -- Change group active back
hl.bind("SUPER + comma",            hl.dsp.group.toggle())                                           -- Toggle group
hl.bind("SUPER + U",                hl.dsp.window.move({ out_of_group = true }))                     -- Ungroup
hl.bind("SUPER + SHIFT + comma",    hl.dsp.group.lock({ action = "toggle" }))                        -- Toggle group lock

-- 7.Window actions
hl.bind("SUPER + left",  hl.dsp.focus({ direction = "left" }))  -- Move left
hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" })) -- Move right
hl.bind("SUPER + up",    hl.dsp.focus({ direction = "up" }))    -- Move up
hl.bind("SUPER + down",  hl.dsp.focus({ direction = "down" }))  -- Move down
hl.bind("SUPER + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))  -- Move window left
hl.bind("SUPER + SHIFT + right", hl.dsp.window.move({ direction = "right" })) -- Move window right
hl.bind("SUPER + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))    -- Move window up
hl.bind("SUPER + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))  -- Move window down
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),   { mouse = true }) -- Move window
hl.bind(v.kbMoveWindow,      hl.dsp.window.drag(),   { mouse = true }) -- Move window
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true }) -- Resize window
hl.bind(v.kbResizeWindow,    hl.dsp.window.resize(), { mouse = true }) -- Resize window
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "fullscreen" })) -- Fullscreen
hl.bind("SUPER + D", hl.dsp.window.fullscreen({ mode = "maximized" }))  -- Fullscreen with borders
hl.bind("SUPER + ALT + space", hl.dsp.window.float({ action = "toggle" })) -- Toggle floating
hl.bind("SUPER + Q", hl.dsp.window.close()) -- Close window
hl.bind("ALT + TAB", hl.dsp.exec_cmd("noctalia msg window-switcher")) -- Window Switcher


-- 8.Apps
hl.bind("SUPER + T", hl.dsp.exec_cmd(v.terminal))      -- Open terminal
hl.bind("SUPER + W", hl.dsp.exec_cmd(v.browser))       -- Open browser
hl.bind("SUPER + C", hl.dsp.exec_cmd(v.editor))        -- Open VSCode
hl.bind("SUPER + G", hl.dsp.exec_cmd("github-desktop")) -- Open Github Desktop
hl.bind("SUPER + E", hl.dsp.exec_cmd(v.fileExplorer))  -- Open file explorer
hl.bind("CTRL + ALT + Escape", hl.dsp.exec_cmd("qps"))         -- Open QPS
hl.bind("CTRL + ALT + V",      hl.dsp.exec_cmd("pavucontrol")) -- Open audio settings
hl.bind("SUPER + P",           hl.dsp.exec_cmd("nwg-displays")) -- Open display settings

-- 9.Utilities
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("hyprpicker -a"))                                -- Colour picker
hl.bind("Print",             hl.dsp.exec_cmd(ipc .. " screenshot-region")) -- Take screenshot
hl.bind("SUPER + V",         hl.dsp.exec_cmd(ipc .. " panel-toggle clipboard"))                -- View clipboard history
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd(ipc .. " panel-toggle wallpaper"))                     -- Select wallpaper

-- Volume
hl.bind("XF86AudioMicMute",  hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
hl.bind("XF86AudioMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),   { locked = true })
hl.bind("SUPER + SHIFT + M", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),   { locked = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ " .. v.volumeStep .. "%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume @DEFAULT_AUDIO_SINK@ " .. v.volumeStep .. "%-"),      { locked = true, repeating = true })

-- Media keys
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(ipc .. " brightness-up"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(ipc .. " brightness-down"), { locked = true, repeating = true })

-- Testing
hl.bind("SUPER + ALT + F12", hl.dsp.exec_cmd("notify-send -u low -i dialog-information-symbolic 'Test notification' \"Here's a really long message to test truncation and wrapping\\nYou can middle click or flick this notification to dismiss it!\" -a 'Shell' -A \"Test1=I got it!\" -A \"Test2=Another action\""), { locked = true })
