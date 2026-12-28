-- Omarchy 3.x themes are still .conf files, so read the current one and apply it.
-- Handles $variables, nested sections and simple windowrule lines.
local dir = os.getenv("HOME") .. "/.config/omarchy/current/theme/"

local lua_theme = io.open(dir .. "hyprland.lua")
if lua_theme then
  lua_theme:close()
  dofile(dir .. "hyprland.lua")
  return
end

local file = io.open(dir .. "hyprland.conf")
if not file then return end

local function trim(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end

local function value_of(v)
  if v == "true" or v == "yes" then return true end
  if v == "false" or v == "no" then return false end
  if tonumber(v) then return tonumber(v) end
  local angle = v:match("%s([%-%d%.]+)deg$")
  if angle then
    local colors = {}
    for c in v:gmatch("rgba?%b()") do colors[#colors + 1] = c end
    if #colors == 0 then
      for c in v:gmatch("0x%x+") do colors[#colors + 1] = c end
    end
    return { colors = colors, angle = tonumber(angle) }
  end
  return v
end

local vars, stack = {}, {}

for raw in file:lines() do
  local line = trim((raw:gsub("#.*$", "")))
  line = line:gsub("%$([%w_]+)", function(n) return vars[n] end)

  local var, var_value = raw:match("^%s*%$([%w_]+)%s*=%s*([^#]*)")
  local section = line:match("^([%w_%.:%-]+)%s*{$")
  local key, val = line:match("^([%w_%.:%-]+)%s*=%s*(.-)$")

  if var then
    vars[var] = trim(var_value)
  elseif section then
    stack[#stack + 1] = section
  elseif line == "}" then
    stack[#stack] = nil
  elseif key == "windowrule" then
    local effect, arg, prop, pattern = val:match("^([%w_]+)%s+(.-),%s*match:([%w_]+)%s+(.+)$")
    if effect then
      if arg == "on" then arg = true elseif arg == "off" then arg = false end
      hl.window_rule({ match = { [prop] = pattern }, [effect] = tonumber(arg) or arg })
    end
  elseif key then
    local path = {}
    for _, s in ipairs(stack) do path[#path + 1] = s end
    for part in key:gmatch("[^%.:]+") do path[#path + 1] = part end

    local root = {}
    local node = root
    for i = 1, #path - 1 do
      node[path[i]] = {}
      node = node[path[i]]
    end
    node[path[#path]] = value_of(val)
    hl.config(root)
  end
end

file:close()
