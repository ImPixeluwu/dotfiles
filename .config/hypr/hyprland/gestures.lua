local v = require("variables")

hl.config({
    gestures = {
        workspace_swipe_distance                 = 700,
        workspace_swipe_cancel_ratio             = 0.15,
        workspace_swipe_min_speed_to_force       = 5,
        workspace_swipe_direction_lock           = true,
        workspace_swipe_direction_lock_threshold = 10,
        workspace_swipe_create_new               = true,
    },
})

hl.gesture({ fingers = v.workspaceSwipeFingers, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = v.gestureFingersMore, direction = "up", action = function()
    hl.dispatch(hl.dsp.window.fullscreen({ mode = "fullscreen" }))
end })
hl.gesture({ fingers = v.gestureFingersMore, direction = "down", action = "float" })
hl.gesture({ fingers = v.gestureFingers, direction = "up", action = function()
    hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized" }))
end })
hl.gesture({ fingers = v.gestureFingers, direction = "right", action = function()
    hl.exec_cmd("wtype -k XF86Back")
end })
hl.gesture({ fingers = v.gestureFingers, direction = "left", action = function()
    hl.exec_cmd("wtype -k XF86Forward")
end })
-- Zoom toggle (replaces hypr-zoom, which relies on the removed `hyprctl keyword`)
hl.gesture({ fingers = v.gestureFingers, direction = "down", action = function()
    local zoomed = hl.get_config("cursor.zoom_factor") > 1.01
    hl.config({ cursor = { zoom_factor = zoomed and 1.0 or 2.0 } })
end })
