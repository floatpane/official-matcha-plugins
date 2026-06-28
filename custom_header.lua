-- custom_header.lua
-- Injects a custom header bar above the inbox showing a session email counter.
-- Demonstrates matcha.ui.add_component() with the "top_left" anchored position.
-- The header updates every time an email is viewed.

local matcha = require("matcha")

local emails_viewed = 0

local function render_header()
    matcha.ui.add_component("header_bar", "  emails viewed: " .. emails_viewed .. "  ", "top_left")
end

matcha.on("startup", function()
    render_header()
end)

matcha.on("email_viewed", function()
    emails_viewed = emails_viewed + 1
    render_header()
end)

matcha.on("folder_changed", function()
    render_header()
end)
