-- Imported by workspaces.lua
local M = {}

local lm = {
  output = "DP-1",
  mode = "1920x1200@60",
  transform = 1,
  position = "0x0",
  scale = 1,
  disabled = false,
}
M.lm = lm.output

local uw = {
  output = "DP-2",
  mode = "5120x2160@120",
  position = "1200x0",
  scale = 1.33,
  disabled = false,
}
M.uw = uw.output

local rm = {
  output = "DP-3",
  mode = "1920x1200@60",
  transform = 1,
  position = "5040x0",
  scale = 1,
  disabled = false,
}
M.rm = rm.output

local tv = {
  output = "HDMI-A-1",
  mode = "3840x2160@165",
  position = "0x1920",
  scale = 1.5,
  disabled = false,
  bitdepth = 10,
  cm = "srgb",
}
M.tv = tv.output

local tv_hdr = {
  output = "HDMI-A-1",
  mode = "3840x2160@165",
  position = "0x1920",
  scale = 1.5,
  disabled = false,
  bitdepth = 10,
  cm = "hdr",
  sdrbrightness = 1.2,
  sdrsaturation = 0.98,
}

-- local function tbl_to_str(tbl)
--   local prefix = ""
--   local parts = {}
--   for key, value in pairs(tbl) do
--     if (key == "output") then
--       prefix = value
--     else
--       table.insert(parts, tostring(key))
--       table.insert(parts, tostring(value))
--     end
--   end
--   return prefix + ", " + table.concat(parts, ", ")
-- end

local function serialize_table(tbl)
  local parts = {}
  for key, value in pairs(tbl) do
    if type(value) == "string" then
      value = '"' .. value .. '"'
    end
    if type(value) == "boolean" then
      value = tostring(value)
    end
    table.insert(parts, key .. " = " .. value)
  end
  return '{ ' .. table.concat(parts, ", ") .. ' }'
end

-- auto start desktop
hl.monitor(lm)
hl.monitor(uw)
hl.monitor(rm)
hl.monitor(tv)
-- hl.monitor({ output = tv.output, disabled = true })

-- auto start tv
-- hl.monitor(tv)
-- hl.monitor({ output = lm.output, disabled = true })
-- hl.monitor({ output = uw.output, disabled = true })
-- hl.monitor({ output = rm.output, disabled = true })

hl.bind("SUPER + minus", hl.dsp.submap("monitor"))

hl.define_submap("monitor", function ()
  hl.bind("escape", hl.dsp.submap("reset"))

  -- Monitors
  hl.bind("1", function ()
    hl.dispatch(hl.dsp.exec_cmd("hyprctl eval '\
      hl.monitor(" .. serialize_table(lm) .. "); \
      hl.monitor(" .. serialize_table(uw) .. "); \
      hl.monitor(" .. serialize_table(rm) .. "); \
      hl.monitor({ output = \"" .. tv.output .. "\", disabled = true })'"))
    hl.dispatch(hl.dsp.submap("reset"))
  end)

  -- Monitors (exclude UW)
  hl.bind("2", function ()
    hl.dispatch(hl.dsp.exec_cmd("hyprctl eval '\
      hl.monitor(" .. serialize_table(lm) .. "); \
      hl.monitor(" .. serialize_table(rm) .. "); \
      hl.monitor({ output = \"" .. uw.output .. "\", disabled = true }); \
      hl.monitor({ output = \"" .. tv.output .. "\", disabled = true })'"))
    hl.dispatch(hl.dsp.submap("reset"))
  end)

  -- TV
  hl.bind("3", function ()
    hl.dispatch(hl.dsp.exec_cmd("hyprctl eval '\
      hl.monitor(" .. serialize_table(tv) .. "); \
      hl.monitor({ output = \"" .. lm.output .. "\", disabled = true }); \
      hl.monitor({ output = \"" .. uw.output .. "\", disabled = true }); \
      hl.monitor({ output = \"" .. rm.output .. "\", disabled = true })'"))
    hl.dispatch(hl.dsp.submap("reset"))
  end)

  -- TV (HDR)
  hl.bind("4", function ()
    hl.dispatch(hl.dsp.exec_cmd("hyprctl eval '\
      hl.monitor(" .. serialize_table(tv_hdr) .. "); \
      hl.monitor({ output = \"" .. lm.output .. "\", disabled = true }); \
      hl.monitor({ output = \"" .. uw.output .. "\", disabled = true }); \
      hl.monitor({ output = \"" .. rm.output .. "\", disabled = true })'"))
    hl.dispatch(hl.dsp.submap("reset"))
  end)

end)

return M
