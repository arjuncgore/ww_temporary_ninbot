local M = {}

-- Example Config Table
-- local cfg = {
--     timer_length = 10, -- seconds
--     hide_in_menu = false,
-- }

-- Floating Windows
local waywall = require("waywall")
local show_ninbot = false

M.show_floating = function(ninbot_shown)
    show_ninbot = ninbot_shown
    return waywall.show_floating(ninbot_shown)
end

M.setup = function(config, cfg)
    cfg = cfg or {}
    cfg.timer_length = cfg.timer_length or 10
    local nb = 0
    local original = config.actions["*-C"]

    if cfg.hide_in_menu then
        waywall.listen("state", function()
            local state = waywall.state()
            if show_ninbot then
                if state.screen == "inworld" and state.inworld == "unpaused" then
                    waywall.show_floating(true)
                else
                    waywall.show_floating(false)
                end
            end
        end)
    end
    config.actions["*-C"] = function()
        if not waywall.get_key("F3") then
            if original then return original() end
            return false
        end

        waywall.press_key("C")
        waywall.show_floating(true)
        show_ninbot = true
        nb = nb + 1
        local nb_cur = nb

        if original then original() end

        if cfg.timer_length > 0 then
            waywall.sleep(1000 * cfg.timer_length)
            if nb_cur == nb then
                waywall.show_floating(false)
                show_ninbot = false
            end
        end
    end
end


return M
