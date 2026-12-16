-- Rex keybinds. The ctrl+space prefix carries over from the Ghostty setup this replaced.
-- Rex does not watch this file. Apply with `rex config reload` (or prefix then r).
-- super+i (Ghostty's inspector) has no Rex counterpart.
-- Appearance is not set here: it lives in the Rex app's Settings.

local prefix = "ctrl+space>"

-- Quick terminal. The shortcut that works from other apps is recorded in
-- Settings > Interface > Quick Terminal.
rex.bind("cmd+s", "client.quick_terminal.toggle")
rex.bind(prefix .. ",", "client.quick_terminal.toggle")

rex.bind(prefix .. "r", "client.config.reload")
rex.bind(prefix .. "x", "client.close") -- focused pane, else tab, else window
rex.bind(prefix .. "c", "client.tab.new")
rex.bind(prefix .. "n", "client.window.new")

-- Tab nav
for i = 1, 9 do
  rex.bind(prefix .. i, "client.tab.goto", { index = i })
end

-- Splitting
rex.bind(prefix .. "\\", "pane.split.right")
rex.bind(prefix .. "-", "pane.split.down")
rex.bind(prefix .. "e", "pane.balance")

-- Split nav
rex.bind(prefix .. "h", "pane.focus.left")
rex.bind(prefix .. "j", "pane.focus.down")
rex.bind(prefix .. "k", "pane.focus.up")
rex.bind(prefix .. "l", "pane.focus.right")
