-- archiver.lua
-- Automatically creates year-based folders for Floatpane emails and moves
-- incoming *@floatpane.com mail into them.
--
-- Uses the on_new_email hook (lightweight, no body loaded) and the
-- matcha.mailbox.create / matcha.message.move APIs.  Both operations are
-- queued and dispatched asynchronously by Matcha so the TUI never freezes.

local matcha = require("matcha")

local DOMAIN = "floatpane.com"

-- Cache of folders we have already created (or know to exist) so we don't
-- queue a redundant CREATE on every incoming email.
local created_folders = {}

matcha.on("on_new_email", function(msg)
	-- Only act on mail addressed to *@floatpane.com.
	-- The "from" field contains the sender address.  We check the To
	-- recipients by looking at msg.to if present, but on_new_email only
	-- provides "from".  For an auto-archiver that files incoming mail, the
	-- most useful signal is the sender domain — if someone at floatpane.com
	-- sent it, file it.  If you'd rather match on the recipient, use the
	-- email_received hook instead (which includes a "to" table).
	if not msg.from:match("@" .. DOMAIN:gsub("%.", "%%.") .. "$") then
		return
	end

	-- Parse the year from date_received (RFC 3339: "2024-06-15T...").
	local year = msg.date_received:sub(1, 4)
	if not year:match("^%d%d%d%d$") then
		matcha.log("floatpane_archiver: could not parse year from " .. msg.date_received)
		return
	end

	local folder = "Floatpane/" .. year

	-- Create the folder once; subsequent emails skip the CREATE call.
	if not created_folders[folder] then
		matcha.mailbox.create(msg.account_id, folder)
		created_folders[folder] = true
	end

	-- Queue the move — Matcha executes it asynchronously after the hook
	-- returns, so the TUI render loop is never blocked.
	matcha.message.move(msg.account_id, msg.uid, msg.folder, folder)
end)
