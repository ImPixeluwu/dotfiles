local v = require("variables")
local c = require("colors")

hl.config({
    general = {
        layout = "dwindle",

        allow_tearing = false, -- Allows `immediate` window rule to work

        gaps_workspaces = v.workspaceGaps,
        gaps_in         = v.windowGapsIn,
        gaps_out        = v.windowGapsOut,
        border_size     = v.windowBorderSize,

        -- Fallback colours, overridden by noctalia.lua
        col = {
            active_border   = c.rgb(c.noctalia.primary),
            inactive_border = c.rgb(c.noctalia.surface),
        },
    },

    dwindle = {
        preserve_split = true,
        smart_split    = false,
        smart_resizing = true,
    },
})
