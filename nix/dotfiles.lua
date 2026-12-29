local debug = true

local M = {}

local function runCmd(cmd, mode)
  local handle = io.popen(cmd, mode)

  if not handle then
    print("Failed to start command.")
    return
  end

  local output = handle:read("*a")
  handle:close()
  output = output:gsub("^%s+", ""):gsub("%s+$", "")

  if debug then
    print("Captured output:\n" .. output)
  end

  return output
end

M.cloneDotfiles = function ()
  runCmd("git clone git@github.com:PigeonCoding/dotfiles.git /dotfiles", "r")
  runCmd("cd /dotfiles && git pull origin master", "r")
end

return M

