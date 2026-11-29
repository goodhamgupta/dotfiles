-- Keep Rex's cmd+k session picker.

-- tmux: ~/.tmux.conf:11,14,15,41-44
rex.bind("ctrl+q>ctrl+q", "pane.send_key", { key = "ctrl+q" })
rex.bind("ctrl+q>\\", "pane.split", { direction = "right" })
rex.bind("ctrl+q>-", "pane.split", { direction = "down" })
rex.bind("shift+left", "pane.resize", { amount = 5, direction = "left" })
rex.bind("shift+right", "pane.resize", { amount = 5, direction = "right" })
rex.bind("shift+down", "pane.resize", { amount = 5, direction = "down" })
rex.bind("shift+up", "pane.resize", { amount = 5, direction = "up" })

-- Direct pane navigation.
rex.bind("ctrl+h", "pane.focus", { direction = "left" })
rex.bind("ctrl+j", "pane.focus", { direction = "down" })
rex.bind("ctrl+k", "pane.focus", { direction = "up" })
rex.bind("ctrl+l", "pane.focus", { direction = "right" })

-- iTerm2: New Bookmarks[0].Keyboard Map["0xf728-0x0"]
rex.bind("delete", "pane.send_key", { key = "ctrl+d" })
