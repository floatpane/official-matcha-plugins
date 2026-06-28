-- minimal_layout.lua
-- Hides the sidebar and status bar for a distraction-free, full-width inbox.
-- Demonstrates matcha.ui.set_visible() to toggle major UI panes.

local matcha = require("matcha")

local hidden = false

matcha.on("startup", function()
    -- Start in minimal mode
    hidden = true
    matcha.ui.set_visible("sidebar", false)
    matcha.ui.set_visible("status_bar", false)
end)

matcha.bind_key("ctrl+m", "inbox", "toggle minimal layout", function()
    hidden = not hidden
    matcha.ui.set_visible("sidebar", not hidden)
    matcha.ui.set_visible("status_bar", not hidden)
    if hidden then
        matcha.notify("Minimal mode: on", {duration = 1.5, kind = "info"})
    else
        matcha.notify("Minimal mode: off", {duration = 1.5, kind = "info"})
    end
end)

matcha.on("shutdown", function()
    -- Restore defaults on exit
    matcha.ui.set_visible("sidebar", true)
    matcha.ui.set_visible("status_bar", true)
end)
