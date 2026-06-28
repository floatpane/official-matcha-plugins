-- floating_clock.lua
-- Injects a live-updating clock as a persistent overlay in the top-right corner.
-- Demonstrates matcha.ui.add_component() with the "top_right" position and
-- matcha.time() for getting the current time inside the sandboxed Lua VM.

local matcha = require("matcha")

local function update_clock()
    local time_str = matcha.time("15:04")
    matcha.ui.add_component("clock", " " .. time_str .. " ", "top_right")
end

matcha.on("startup", function()
    update_clock()
end)

-- Re-render the clock whenever the user navigates or views an email so
-- it stays reasonably fresh during a session.
matcha.on("folder_changed", function()
    update_clock()
end)

matcha.on("email_viewed", function()
    update_clock()
end)
