local v = require("variables")

hl.config({
    input = {
        kb_layout          = "latam",
        numlock_by_default = true,
        --repeat_delay = 250,
        --repeat_rate = 35,

        focus_on_close = 1,

        touchpad = {
            natural_scroll       = true,
            disable_while_typing = v.touchpadDisableTyping,
            scroll_factor        = v.touchpadScrollFactor,
        },

        kb_file = os.getenv("HOME") .. "/.config/hypr/custom_keymap.xkb",
    },

    binds = {
        scroll_event_delay = 0,
    },

    cursor = {
        hotspot_padding = 1,
    },
})
