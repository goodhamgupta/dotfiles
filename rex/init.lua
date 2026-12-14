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

-- tmux copy mode. Codex keeps older messages outside terminal scrollback,
-- so scroll its transcript first, then use v for Rex's selection cursor.
local terminal = "com.superlogical.terminal"
local function in_codex()
  local modes = rex.block.call(terminal, "modes", {})
  if not modes or modes.screen ~= "alternate" then return false end
  local process = rex.block.call(terminal, "process", {})
  return process and process.foreground and process.foreground.name == "codex"
end

local function scroll_row(ctx, delta)
  assert(rex.call("block.event", {
    session_id = ctx.session_id,
    block_id = ctx.block_id,
    event = { type = "wheel", payload = { x = 1, y = 1, delta_y = delta } },
  }))
end

rex.action{
  name = "browse_history",
  title = "Browse Terminal or Codex History",
  run = function(ctx)
    if in_codex() then
      scroll_row(ctx, -1)
      rex.client.queue("client.mode.enter", { name = "codex_scroll" })
    else
      rex.client.queue("pane.copy_mode.enter")
    end
  end,
}

rex.action{
  name = "history_page_down",
  title = "Page Down in Terminal or App",
  repeats = true,
  run = function()
    local modes = rex.block.call(terminal, "modes", {})
    if modes and modes.screen == "alternate" then
      rex.client.queue("pane.send_key", { key = "pagedown" })
    else
      rex.client.queue("client.scroll.page_down")
    end
  end,
}

for _, prefix in ipairs({ "ctrl+q>", "ctrl+q>ctrl+" }) do
  rex.bind(prefix .. "[", "browse_history")
  rex.bind(prefix .. "]", "history_page_down")
  rex.bind("codex_scroll/" .. prefix .. "[", "pane.send_key", { key = "pageup" })
  rex.bind("codex_scroll/" .. prefix .. "]", "pane.send_key", { key = "pagedown" })
end

rex.mode("codex_scroll", { exclusive = true })
rex.action{
  name = "codex_scroll_row",
  title = "Scroll Codex by One Row",
  args = { delta = "integer" },
  repeats = true,
  run = function(ctx, args)
    if in_codex() then scroll_row(ctx, args.delta) end
  end,
}
rex.bind("codex_scroll/k", "codex_scroll_row", { delta = -1 })
rex.bind("codex_scroll/j", "codex_scroll_row", { delta = 1 })
rex.bind("codex_scroll/h", "pane.send_key", { key = "pageup" })
rex.bind("codex_scroll/l", "pane.send_key", { key = "pagedown" })

rex.action{
  name = "leave_codex_scroll",
  title = "Leave Codex Scrolling",
  run = function()
    rex.client.queue("client.mode.exit")
    if in_codex() then rex.client.queue("pane.send_key", { key = "ctrl+end" }) end
  end,
}
rex.bind("codex_scroll/q", "leave_codex_scroll")
rex.bind("codex_scroll/escape", "leave_codex_scroll")

rex.action{
  name = "select_codex_text",
  title = "Select Visible Codex Text",
  run = function()
    rex.client.queue("client.mode.exit")
    rex.client.queue("pane.copy_mode.enter")
    rex.client.queue("pane.copy_mode.select", { mode = "char" })
  end,
}
rex.bind("codex_scroll/v", "select_codex_text")
