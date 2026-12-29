M = {}

function M.merge(a, b)
  local result = {}
  for k, v in pairs(a) do result[k] = v end
  for k, v in pairs(b) do result[k] = v end
  return result
end

function M.crawl_directory(root)
  local result = {}

  -- Quote a path for the shell: wrap in single quotes, escape any ' inside.
  local function shell_quote(s)
    return "'" .. (s:gsub("'", "'\\''")) .. "'"
  end

  local cmd = "find " .. shell_quote(root)
      .. " -type f -name '*.lua' -print0 2>/dev/null"

  local handle, err = io.popen(cmd, "r")
  if not handle then
    error("failed to run find: " .. tostring(err), 2)
  end

  -- -print0 makes find emit NUL-separated paths, so filenames with
  -- newlines in them don't break the parse.
  local data = handle:read("*a")
  handle:close()

  for full_path in data:gmatch("[^%z]+") do
    local filename = full_path:match("[^/]+$")
    local key = filename:gsub("%.lua$", "")
    if result[key] then
      error(string.format(
        "duplicate key %q (from files %q and %q):\n  %s\n  %s",
        key,
        result[key]:match("[^/]+$"),
        filename,
        result[key],
        full_path
      ), 2)
    end
    result[key] = full_path
  end

  return result
end

function M.hostname()
  local file = io.popen("hostname")
  if file then
    local res = file:read("*l")
    file:close()
    if res then
      return res:gsub("^%s+", ""):gsub("%s+$", "")
    end
  end

  return "none"
end

function M.merge_into(target, source)
  for k, v in pairs(source) do
    if target[k] ~= nil then
      error(string.format("duplicate key %q during merge", k), 2)
    end
    target[k] = v
  end
  return target
end

function M.runCmd(cmd, mode)
  local handle = io.popen(cmd, mode)

  if not handle then
    print("Failed to start command.")
    return
  end

  local output = handle:read("*a")
  handle:close()
  output = output:gsub("^%s+", ""):gsub("%s+$", "")

  return output
end


return M
