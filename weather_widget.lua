-- weather_widget.lua
-- Fetches the current weather and injects it as a persistent overlay in the
-- top-right corner. Re-fetches every few folder changes to stay fresh.
-- Demonstrates matcha.ui.add_component() with the "top_right" position
-- combined with matcha.http() for data fetching.

local matcha = require("matcha")

local CITY = "London"
local REFRESH_FOLDER_COUNT = 5  -- re-fetch weather every N folder changes
local folder_changes = 0

local function fetch_and_display()
    local res, err = matcha.http({
        url = "https://wttr.in/" .. CITY .. "?format=%t+%C",
    })

    if err then
        matcha.log("weather_widget: " .. err)
        matcha.ui.add_component("weather", " weather unavailable ", "top_right")
        return
    end

    if res.status == 200 then
        local weather = res.body:gsub("\n", "")
        matcha.ui.add_component("weather", " " .. weather .. " ", "top_right")
    else
        matcha.log("weather_widget: HTTP " .. tostring(res.status))
    end
end

matcha.on("startup", function()
    fetch_and_display()
end)

matcha.on("folder_changed", function()
    folder_changes = folder_changes + 1
    if folder_changes >= REFRESH_FOLDER_COUNT then
        folder_changes = 0
        fetch_and_display()
    end
end)
