-- Colours (replaces scheme/current.conf)
--
-- Base palette from the old caelestia scheme. Border and groupbar colours set
-- from here are fallbacks: Noctalia v5 overrides them through noctalia.lua
-- (require("noctalia").apply_theme() at the end of hyprland.lua).

local M = {
    -- caelestia scheme (scheme/default.conf)
    primary          = "c2c1ff",
    onPrimary        = "2a2a60",
    secondary        = "c6c4e0",
    surface          = "131317",
    surfaceContainer = "201f23",
    onSurfaceVariant = "c8c5d1",
    outline          = "918f9a",

    -- Catppuccin Lavender, used until noctalia.lua is generated
    noctalia = {
        primary   = "b4befe",
        surface   = "1e1e2e",
        secondary = "f5bde6",
        error     = "f38ba8",
    },
}

function M.rgb(hex)
    return "rgb(" .. hex .. ")"
end

function M.rgba(hex)
    return "rgba(" .. hex .. ")"
end

return M
