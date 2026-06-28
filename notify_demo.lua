-- notify_demo.lua
-- Demonstrates the non-blocking notification API with all available options.
-- Press Ctrl+T in the inbox to cycle through notification styles.

local matcha = require("matcha")

local cycle = 0

local demos = {
    function()
        -- Backward-compatible form: just message + duration
        matcha.notify("Simple info toast (old API style)", 3)
    end,
    function()
        -- Info with title
        matcha.notify("You have 3 new emails.", {
            duration = 4,
            kind = "info",
            title = "Inbox Update",
            closable = true,
        })
    end,
    function()
        -- Warning, auto-close only (not closable by key)
        matcha.notify("This email has no subject line.", {
            duration = 5,
            kind = "warning",
            title = "Heads Up",
            closable = false,
        })
    end,
    function()
        -- Error, closable, longer duration
        matcha.notify("Failed to connect to IMAP server.", {
            duration = 8,
            kind = "error",
            title = "Connection Error",
            closable = true,
        })
    end,
    function()
        -- Minimal: just the message, everything defaults
        matcha.notify("Quick ping!")
    end,
}

matcha.bind_key("ctrl+t", "inbox", "cycle notification demo", function()
    local demo = demos[(cycle % #demos) + 1]
    cycle = cycle + 1
    demo()
end)
