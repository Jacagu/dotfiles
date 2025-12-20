local M = {}

local function get_poetry_path()
  local handle = io.popen 'poetry env info --path 2>/dev/null'
  if handle then
    local result = handle:read '*a'
    handle:close()
    result = result:gsub('%s+', '') -- limpia saltos de línea
    if result ~= '' then
      return result .. '/bin/python'
    end
  end
  return nil
end

function M.register_poetry_path(client)
  local path = get_poetry_path()
  if path then
    client.config.settings.python = {
      pythonPath = path,
    }
  end
end

return M
