-- Minimal Hammerspoon for ad-hoc automations on the laptop.
-- `hs -c "..."` runs Lua from a terminal; saving any .lua file here reloads the config.
require("hs.ipc")

configWatcher = hs.pathwatcher.new(hs.configdir, function(files)
  for _, file in ipairs(files) do
    if file:sub(-4) == ".lua" then
      hs.reload()
      return
    end
  end
end):start()
