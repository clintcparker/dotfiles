-- ~/.config/rex/init.lua

-- Open a new tab running Claude Code in the current pane's directory.
rex.action{
  name     = "claude_tab",
  title    = "New Claude Tab",
  keywords = "claude agent ai",
  run      = function(ctx, args)
    local cwd = nil
    if ctx.block_id then
      local ok, res = pcall(rex.block.call, "com.superlogical.terminal", "pwd", {})
      if ok and res and res.pwd then
        cwd = res.pwd:gsub("^file://[^/]*", ""):gsub("%%(%x%x)", function(h)
          return string.char(tonumber(h, 16))
        end)
      end
    end
    local _, err = rex.session.new_window{
      layout = rex.layout.block{
        flavor  = "com.superlogical.terminal.shell",
        options = { command = { "claude -d /Users/clint/claude-code-work-dirs/misc" }, cwd = cwd },
      },
    }
    if err ~= nil then error(err, 0) end
  end,
}

rex.bind("ctrl+cmd+t", "claude_tab")
