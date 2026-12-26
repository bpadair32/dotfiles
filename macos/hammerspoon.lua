-- App hotkeys, matching the Hyprland Super binds. Symlink to ~/.hammerspoon/init.lua
-- Cmd+Space (launcher) is set inside Raycast.

local function open(...)
  hs.task.new("/usr/bin/open", nil, { ... }):start()
end

local function kitty(cmd)
  local args = { "-n", "-a", "kitty", "--args", "--single-instance", "-d", os.getenv("HOME") }
  if cmd then
    -- Apps started from the GUI don't get the PATH set in zshrc
    for _, a in ipairs({ "/bin/zsh", "-c", "export PATH=$HOME/repos/dotfiles/macos/bin:/opt/homebrew/bin:$PATH; exec " .. cmd }) do
      table.insert(args, a)
    end
  end
  open(table.unpack(args))
end

local cmd, cmdShift = { "cmd" }, { "cmd", "shift" }

hs.hotkey.bind(cmd, "q", function() kitty() end)
hs.hotkey.bind(cmdShift, "q", function() kitty("tmux") end)
hs.hotkey.bind(cmd, "e", function() kitty("yazi") end)
hs.hotkey.bind(cmd, "b", function() open("-a", "Zen") end)
hs.hotkey.bind(cmdShift, "b", function() open("-a", "Google Chrome") end)
hs.hotkey.bind(cmdShift, "v", function() open("raycast://extensions/raycast/clipboard-history/clipboard-history") end)
hs.hotkey.bind(cmd, ".", function() open("raycast://extensions/raycast/emoji-symbols/search-emoji-symbols") end)
hs.hotkey.bind(cmdShift, "l", hs.caffeinate.lockScreen)
