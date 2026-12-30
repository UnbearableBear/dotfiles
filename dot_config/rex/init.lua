-- Rex config, migrated from iTerm2 (GlobalKeyMap and Default profile Keyboard Map).

-- iTerm2 GlobalKeyMap 0xd-0x20000-0x24: shift+enter sends "\n"
rex.bind("shift+enter", "pane.send_key", { key = "ctrl+j" })

-- iTerm2 Default profile Keyboard Map
rex.bind("alt+backspace", "pane.send_key", { key = "alt+backspace" }) -- 0x7f-0x80000: hex 0x1b 0x7f
rex.bind("cmd+left", "pane.send_key", { key = "ctrl+a" })             -- 0xf702-0x300000: hex 0x1
rex.bind("cmd+right", "pane.send_key", { key = "ctrl+e" })            -- 0xf703-0x300000: hex 0x5
rex.bind("cmd+backspace", "pane.send_key", { key = "ctrl+u" })        -- 0x7f-0x100000: hex 0x15
rex.bind("delete", "pane.send_key", { key = "ctrl+d" })               -- 0xf728-0x0: hex 0x4
