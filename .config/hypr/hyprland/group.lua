local c = require("colors")
local n = c.noctalia

-- Border/groupbar colours are fallbacks, overridden by noctalia.lua
hl.config({
    group = {
        col = {
            border_active          = c.rgb(n.secondary),
            border_inactive        = c.rgb(n.surface),
            border_locked_active   = c.rgb(n.error),
            border_locked_inactive = c.rgb(n.surface),
        },

        groupbar = {
            font_family               = "JetBrains Mono NF",
            font_size                 = 15,
            gradients                 = true,
            gradient_round_only_edges = false,
            gradient_rounding         = 5,
            height                    = 25,
            indicator_height          = 0,
            gaps_in                   = 3,
            gaps_out                  = 3,

            text_color = c.rgb(c.onPrimary),
            col = {
                active          = c.rgb(n.secondary),
                inactive        = c.rgb(n.surface),
                locked_active   = c.rgb(n.error),
                locked_inactive = c.rgb(n.surface),
            },
        },
    },
})
