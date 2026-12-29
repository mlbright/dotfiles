-- Rex configuration, translated from ~/.tmux.conf
-- Reload with: rex config reload   (or Ctrl+B then R)

---------------------------------------------------------------------------
-- Prefix: Ctrl+B (tmux default). Each binding is "ctrl+b>KEY".
-- Ctrl+B no longer reaches the terminal on its own; press it twice to send one.
---------------------------------------------------------------------------
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

---------------------------------------------------------------------------
-- From .tmux.conf
---------------------------------------------------------------------------

-- bind c new-window -c "#{pane_current_path}"
rex.bind("ctrl+b>c", "client.tab.new")

-- bind '"' split-window -c "#{pane_current_path}"   (new pane below)
rex.bind("ctrl+b>shift+'", "pane.split", { direction = "down" })

-- bind % split-window -h -c "#{pane_current_path}"  (new pane to the right)
rex.bind("ctrl+b>shift+5", "pane.split", { direction = "right" })

-- bind | split-window -h   /   bind - split-window -v   (commented out in tmux)
-- rex.bind("ctrl+b>shift+\\", "pane.split", { direction = "right" })
-- rex.bind("ctrl+b>-", "pane.split", { direction = "down" })

-- bind -r h/j/k/l resize-pane -L/-D/-U/-R 5   (commented out in tmux)
-- tmux's -r (repeatable) maps to a Rex key mode. Ctrl+B R is reload, so
-- this enters with Ctrl+B Shift+R; Escape or Enter leaves.
-- rex.mode("resize", { exclusive = true })
-- rex.bind("ctrl+b>shift+r", "client.mode.enter", { name = "resize" })
-- rex.bind("resize/h", "pane.resize", { direction = "left",  amount = 5 })
-- rex.bind("resize/j", "pane.resize", { direction = "down",  amount = 5 })
-- rex.bind("resize/k", "pane.resize", { direction = "up",    amount = 5 })
-- rex.bind("resize/l", "pane.resize", { direction = "right", amount = 5 })
-- rex.bind("resize/enter", "client.mode.exit")

-- bind-key y run-shell "tmux save-buffer - | pbcopy"
-- Rex copies straight to the macOS clipboard, so y copies the selection.
rex.bind("ctrl+b>y", "pane.copy")

-- bind r source-file ~/.tmux.conf
rex.bind("ctrl+b>r", "client.config.reload")

---------------------------------------------------------------------------
-- tmux built-in defaults your prefix workflow relies on
---------------------------------------------------------------------------
rex.bind("ctrl+b>n", "client.tab.next")
rex.bind("ctrl+b>p", "client.tab.previous")
for i = 1, 9 do
  rex.bind("ctrl+b>" .. i, "client.tab.goto", { index = i })
end
rex.bind("ctrl+b>,", "client.tab.rename")
rex.bind("ctrl+b>shift+7", "client.tab.close")          -- &  kill-window
rex.bind("ctrl+b>x", "pane.close")                      -- kill-pane
rex.bind("ctrl+b>z", "pane.zoom")                       -- resize-pane -Z
rex.bind("ctrl+b>o", "pane.focus_next")                 -- select-pane next
rex.bind("ctrl+b>left", "pane.focus.left")
rex.bind("ctrl+b>right", "pane.focus.right")
rex.bind("ctrl+b>up", "pane.focus.up")
rex.bind("ctrl+b>down", "pane.focus.down")
rex.bind("ctrl+b>shift+1", "pane.move_to_new_tab")      -- !  break-pane
rex.bind("ctrl+b>[", "pane.copy_mode.enter")            -- copy-mode
rex.bind("ctrl+b>s", "session.switch")                  -- choose-session
rex.bind("ctrl+b>shift+4", "session.rename")            -- $  rename-session
rex.bind("ctrl+b>shift+[", "pane.move.left")            -- {  swap-pane -U
rex.bind("ctrl+b>shift+]", "pane.move.right")           -- }  swap-pane -D

---------------------------------------------------------------------------
-- tmux options with no Rex setting (Rex handles these itself)
---------------------------------------------------------------------------
-- set -sg escape-time 0           tmux-only input delay; Rex doesn't add one.
-- set -g default-terminal ...     Rex sets TERM itself.
-- set -g history-limit 10000      Rex keeps ~64 MiB of scrollback per pane
--                                 (~100k lines); it isn't configurable.
-- set -g set-clipboard on         Rex is the terminal (libghostty), so OSC 52
-- terminal-features ghostty:clip  and escape sequences go to it directly;
-- set -g allow-passthrough on     no passthrough setting is needed.
-- set -g mouse on (commented)     Not applicable; Rex is a native app.
