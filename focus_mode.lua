-- focus_mode.lua
-- A plugin that combines visibility toggles, text overrides, and custom
-- components to create a "focus mode" — hiding the sidebar, relabeling the
-- header, and injecting a motivational quote at the bottom of the screen.
-- Toggled on/off with a single keybinding.

local matcha = require("matcha")

local quotes = {
    "Inbox zero is a journey, not a destination.",
    "One email at a time.",
    "Reply boldly, archive freely.",
    "The best email is the one you just sent.",
    "Focus on what matters, not what pings.",
}

local active = false
local current_quote = ""

local function enable()
    active = true
    current_quote = quotes[math.random(#quotes)]

    -- Hide the sidebar for distraction-free reading
    matcha.ui.set_visible("sidebar", false)

    -- Override the inbox title to show "Focus Mode"
    matcha.ui.set_text("folder_inbox.folders_title", "")

    -- Inject a quote at the bottom of the screen
    matcha.ui.add_component("quote", "  " .. current_quote .. "  ", "bottom_left")

    matcha.notify("Focus mode enabled", {duration = 2, kind = "info", closable = true})
end

local function disable()
    active = false

    -- Restore all UI elements
    matcha.ui.set_visible("sidebar", true)

    -- Remove the quote component by setting empty content
    matcha.ui.add_component("quote", "", "bottom_left")

    matcha.notify("Focus mode disabled", {duration = 2, kind = "info", closable = true})
end

matcha.on("startup", function()
    -- Don't auto-enable; let the user decide with the keybinding.
end)

matcha.bind_key("ctrl+f", "inbox", "toggle focus mode", function()
    if active then
        disable()
    else
        enable()
    end
end)

matcha.on("shutdown", function()
    if active then
        disable()
    end
end)
