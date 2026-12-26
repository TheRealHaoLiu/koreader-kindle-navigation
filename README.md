# koreader-kindle-navigation

A small [KOReader](https://github.com/koreader/koreader) user patch, plus a few
settings, that make page navigation feel like a stock Kindle. For people who
moved from the Kindle reader to KOReader and keep opening menus when they meant
to turn a page.

Tested on a Kindle Colorsoft with KOReader v2026.07.1. It should work on other
touch devices, but that has not been tried. The gestures follow Amazon's Kindle
Colorsoft user guide.

## What the patch changes

| Gesture while reading | Stock KOReader | With the patch |
|---|---|---|
| Tap at the bottom | Opens the settings panel | Turns the page |
| Swipe up from the bottom | Opens the settings panel | Opens the Page Browser (closest thing to Page Flip) |
| Swipe down from the top | Opens the menus | Opens the light controls |

A tap at the top still opens the menus, and the settings panel with them.

## Install

1. Copy `2-kindle-navigation.lua` to `koreader/patches/` on the device. Create
   the folder if it is not there. On a Kindle that is `/mnt/us/koreader/patches/`.
2. Restart KOReader.

To remove it, delete the file and restart KOReader.

## Settings that complete the match

These are ordinary KOReader settings, so the patch does not touch them. The gear
and tools icons are in the top menu. Open a book first, except for the menu zone,
which is only in the file browser's menu.

- **Tap zones:** gear → *Taps and gestures* → *Page turns* → *Tap zones* →
  *Left / right*, then set backward / forward to 19% / 81%.
- **Menu zone:** in the file browser, tools → *More tools* → *Advanced settings* →
  `DTAP_ZONE_MENU`, set `h` to `0.22`, then restart KOReader. The top fifth of the page then opens the menus, as on a
  Kindle.
- **Corners and edges:** gear → *Taps and gestures* → *Gesture manager*. Set
  these to *Pass through* (not *Nothing*, which swallows the tap): tap top left,
  tap bottom left, and the one-finger swipes on the left and right edges. They otherwise enter page-flipping mode, toggle
  the light, or change brightness and warmth. Tap top right already toggles a
  bookmark, as on a Kindle.

The percentages are measured from the tap zone picture in Amazon's guide, so
they are approximate.

## Manga that opens right to left

No patch needed: KOReader can set the reading direction by folder. Create
`koreader/settings/directory_defaults.lua`, or open it with *Tweak document
settings* in the menu, and use the path of your own manga folder:

```lua
return {
    ["/mnt/us/books/Manga"] = {
        ["inverse_reading_order"] = true, -- page turns right to left
        ["invert_ui_layout"] = true, -- thumbnails and progress bar too
    },
}
```

- The folder must be inside KOReader's home folder.
- It applies the first time a book is opened. For a book you have already
  opened, use gear → *Taps and gestures* → *Page turns* → *Invert page turn taps
  and swipes*.

## License

MIT
