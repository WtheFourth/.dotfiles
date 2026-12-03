-- Mirrors ~/.config/tmux/tmux.conf, plus the tmux defaults it relies on.

local prefix = "ctrl+space"
local function bind(keys, action, args)
  rex.bind(prefix .. ">" .. keys, action, args)
end

bind("ctrl+space", "pane.send_key", { key = "ctrl+space" })

-- Tabs (tmux windows)
bind("c", "client.tab.new")
bind("n", "client.tab.next")
bind("p", "client.tab.previous")
bind(",", "client.tab.rename")
bind("shift+7", "client.tab.close")
bind("shift+1", "pane.move_to_new_tab")
for i = 1, 9 do
  bind(tostring(i), "client.tab.goto", { index = i })
end
bind("0", "client.tab.goto", { index = 10 })

-- Sessions
bind("s", "session.switch")
bind("shift+4", "session.rename")
bind("shift+9", "session.previous")
bind("shift+0", "session.next")

-- Splits
bind("ctrl+h", "pane.split", { direction = "left" })
bind("ctrl+l", "pane.split", { direction = "right" })
bind("ctrl+k", "pane.split", { direction = "up" })
bind("ctrl+j", "pane.split", { direction = "down" })
bind("shift+5", "pane.split", { direction = "right" })
bind("shift+'", "pane.split", { direction = "down" })

-- Pane focus
bind("h", "pane.focus", { direction = "left" })
bind("j", "pane.focus", { direction = "down" })
bind("k", "pane.focus", { direction = "up" })
bind("l", "pane.focus", { direction = "right" })
bind("left", "pane.focus", { direction = "left" })
bind("down", "pane.focus", { direction = "down" })
bind("up", "pane.focus", { direction = "up" })
bind("right", "pane.focus", { direction = "right" })
bind("o", "pane.focus_next")
bind(";", "pane.focus_previous")

-- Pane management
bind("z", "pane.zoom")
bind("x", "pane.close")
bind("shift+[", "pane.move", { direction = "left" })
bind("shift+]", "pane.move", { direction = "right" })

-- Copy mode
bind("[", "pane.copy_mode.enter")
bind("]", "pane.paste")

-- Resize: tmux `bind -r` repeats; Rex has no repeat timer, so the keys also live in a mode
bind("shift+h", "pane.resize", { amount = 5, direction = "left" })
bind("shift+j", "pane.resize", { amount = 5, direction = "down" })
bind("shift+k", "pane.resize", { amount = 5, direction = "up" })
bind("shift+l", "pane.resize", { amount = 5, direction = "right" })

rex.mode("repeat", { exclusive = true })
bind("r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 5, direction = "right" })

-- Layouts: Rex only balances splits, so even-vertical and even-horizontal both map to it
rex.mode("layouts", { exclusive = true })
bind("ctrl+e", "client.mode.enter", { name = "layouts" })
rex.bind("layouts/escape", "client.mode.exit")
rex.bind("layouts/ctrl+v", "pane.balance")
rex.bind("layouts/ctrl+h", "pane.balance")

-- Config
bind("shift+r", "client.config.reload")
