-- Kindle-like reading gestures. Delete this file and
-- restart KOReader to get the stock behaviour back.
--   tap at the bottom        -> turns the page (stock: settings panel)
--   swipe up from the bottom -> Page Browser   (stock: settings panel)
--   swipe down from the top  -> light controls (stock: menus)
-- The menus still open with a tap at the top. Tap zone sizes and corner taps
-- are ordinary settings, not part of this file.
local Event = require("ui/event")
local ReaderConfig = require("apps/reader/modules/readerconfig")
local ReaderMenu = require("apps/reader/modules/readermenu")

-- Not handled here, so the tap falls through to the page-turn zones.
function ReaderConfig:onTapShowConfigMenu() end

-- The same drag arrives as "pan" events first and one "swipe" at the end.
-- Swallow the pans and act once, on the swipe, so that the rest of the
-- gesture does not land in the window that just opened.
local function onSwipe(self, ges, direction, event_name)
    if ges.direction ~= direction then return end
    if ges.ges == "swipe" then
        self.ui:handleEvent(Event:new("HandledAsSwipe")) -- cancel any pan scroll made
        self.ui:handleEvent(Event:new(event_name))
    end
    return true
end

function ReaderConfig:onSwipeShowConfigMenu(ges)
    return onSwipe(self, ges, "north", "ShowPageBrowser")
end

function ReaderMenu:onSwipeShowMenu(ges)
    return onSwipe(self, ges, "south", "ShowFlDialog")
end
