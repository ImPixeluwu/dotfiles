-- ### Hyprland ###
local c = require("colors")

return {
    -- Apps
    terminal     = "kitty",
    browser      = "brave",
    editor       = "/snap/bin/code",
    fileExplorer = "nautilus",

    -- Touchpad
    touchpadDisableTyping = false,
    touchpadScrollFactor  = 0.5,
    workspaceSwipeFingers = 4,
    gestureFingers        = 3,
    gestureFingersMore    = 4,

    -- Blur
    blurEnabled      = false,
    blurSpecialWs    = false,
    blurPopups       = true,
    blurInputMethods = true,
    blurSize         = 8,
    blurPasses       = 2,
    blurXray         = false,

    -- Shadow
    shadowEnabled     = false,
    shadowRange       = 20,
    shadowRenderPower = 3,
    shadowColour      = c.rgba(c.surface .. "d4"),

    -- Gaps
    workspaceGaps       = 5,
    windowGapsIn        = 1,
    windowGapsOut       = 5,
    singleWindowGapsOut = 5,

    -- Window styling
    windowOpacity  = 0.95,
    windowRounding = 5,

    windowBorderSize           = 3,
    activeWindowBorderColour   = c.rgba(c.primary .. "e6"),
    inactiveWindowBorderColour = c.rgba(c.onSurfaceVariant .. "11"),

    -- Misc
    volumeStep  = 10, -- In percent
    cursorTheme = "sweet-cursors",
    cursorSize  = 24,

    -- ### Keybinds ###
    -- Workspaces
    kbMoveWinToWs      = "SUPER + ALT",
    kbMoveWinToWsGroup = "CTRL + SUPER + ALT",
    kbGoToWs           = "SUPER",
    kbGoToWsGroup      = "CTRL + SUPER",

    -- Window actions
    kbMoveWindow   = "SUPER + Z",
    kbResizeWindow = "SUPER + X",
}
