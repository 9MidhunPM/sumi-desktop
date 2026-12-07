-- Optional personal input and gestures; see examples/README.md.
hl.config({
    input = {
        kb_layout    = "us",
        kb_variant   = "",
        kb_model     = "",
        kb_options   = "",
        kb_rules     = "",

        follow_mouse   = 1,
        sensitivity    = 0.1,
        accel_profile  = "adaptive",
        scroll_factor  = 3.0,

        touchpad = {
            natural_scroll        = true,
            disable_while_typing  = true,
            tap_to_click          = true,
            clickfinger_behavior  = true,
            tap_and_drag          = true,
            drag_lock             = true,
            scroll_factor         = 0.5,
            middle_button_emulation = true,
        },
    },
})

-- 3-finger swipe horizontal: switch workspaces (fires on gesture completion)
hl.gesture({ fingers = 3, direction = "left",  action = function() hl.dispatch(hl.dsp.focus({ workspace = "r+1" })) end })
hl.gesture({ fingers = 3, direction = "right", action = function() hl.dispatch(hl.dsp.focus({ workspace = "r-1" })) end })

-- 3-finger swipe vertical: scratchpad & toggle floating
hl.gesture({ fingers = 3, direction = "up",    action = function() hl.dispatch(hl.dsp.workspace.toggle_special("magic")) end })

-- 4-finger swipe horizontal: move window across workspaces (with auto-follow)
hl.gesture({ fingers = 4, direction = "left",  action = function() hl.dispatch(hl.dsp.window.move({ workspace = "r+1", follow = true })) end })
hl.gesture({ fingers = 4, direction = "right", action = function() hl.dispatch(hl.dsp.window.move({ workspace = "r-1", follow = true })) end })

-- 4-finger swipe vertical: special workspace transfer
hl.gesture({ fingers = 4, direction = "up",    action = function() hl.dispatch(hl.dsp.window.move({ workspace = "special:magic" })) end })
-- >>> SUMI OVERVIEW GESTURE START
hl.gesture({ fingers = 4, direction = "down", action = function()
    if hl.get_active_special_workspace() then
        hl.dispatch(hl.dsp.window.move({ workspace = "+0", follow = true }))
    else
        hl.exec_cmd((os.getenv("HOME") or "") .. "/.local/bin/desktopctl ipc sumi toggle overview")
    end
end })
-- <<< SUMI OVERVIEW GESTURE END
