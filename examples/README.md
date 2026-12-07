# Optional input profile

`personal-input.lua` records the active desktop's input and touchpad gesture settings. The machine-specific mouse override is omitted. To try it after installing Sumi, add this line to `~/.config/hypr/local.lua` (create that file if needed):

```lua
dofile(os.getenv("HOME") .. "/path/to/sumi-desktop/examples/personal-input.lua")
```

Replace `/path/to/sumi-desktop` with the actual checkout path. Review sensitivity, scrolling, and gestures for your hardware. The four-finger down overview gesture requires the installed `desktopctl`. Existing gesture bindings may need adjustment to avoid conflicts. This is an optional profile and is not installed automatically.
