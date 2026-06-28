-- relabel.lua
-- Overrides standard UI labels with custom names.
-- Demonstrates matcha.ui.set_text() to rename built-in strings.

local matcha = require("matcha")

matcha.on("startup", function()
    -- Rename the sidebar title from "Folders" to "Mailboxes"
    matcha.ui.set_text("folder_inbox.folders_title", "Mailboxes")

    -- Rename the main menu prompt
    matcha.ui.set_text("choice.what_to_do", "What's the plan, boss?")
end)

matcha.on("shutdown", function()
    matcha.ui.set_text("folder_inbox.folders_title", "")
    matcha.ui.set_text("choice.what_to_do", "")
end)
