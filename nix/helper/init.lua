M = {}

function M.merge(a, b)
  local result = {}
  for k, v in pairs(a) do result[k] = v end
  for k, v in pairs(b) do result[k] = v end
  return result
end

function M.crawl_directory(root)
  local lfs = require("lfs")
  local result = {}

  -- Normalize: strip trailing slash (except for root "/")
  if #root > 1 and root:sub(-1) == "/" then
    root = root:sub(1, -2)
  end

  local function join(dir, name)
    if dir == "/" then
      return "/" .. name
    end
    return dir .. "/" .. name
  end

  local function strip_lua(name)
    return (name:gsub("%.lua$", ""))
  end

  local function recurse(path)
    for entry in lfs.dir(path) do
      if entry ~= "." and entry ~= ".." then
        local full_path = join(path, entry)
        local attr = lfs.attributes(full_path)
        if attr then
          if attr.mode == "directory" then
            recurse(full_path)
          elseif attr.mode == "file" then
            local key = strip_lua(entry)
            if result[key] then
              error(string.format(
                "duplicate key %q (from files %q and %q):\n  %s\n  %s",
                key,
                result[key]:match("[^/]+$"),
                entry,
                result[key],
                full_path
              ), 2)
            end
            result[key] = full_path
          end
        end
      end
    end
  end

  recurse(root)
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

return M
