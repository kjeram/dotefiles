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
  mode = "3840x2160@120",
  position = "0x1920",
  scale = 1.5,
  disabled = false,
  bitdepth = 10,
  cm = "srgb",
}
M.tv = tv.output

local tv_hdr = {
  output = "HDMI-A-1",
  mode = "3840x2160@120",
  position = "0x1920",
  scale = 1.5,
  disabled = false,
  bitdepth = 10,
  cm = "hdr",
  sdrbrightness = 1.2,
  sdrsaturation = 0.98,
}

hl.monitor(lm)
hl.monitor(uw)
hl.monitor(rm)
hl.monitor({ output = tv.output, disabled = true })

hl.bind("SUPER + minus", hl.dsp.submap("monitor"))

hl.define_submap("monitor", function()
  hl.bind("escape", hl.dsp.submap("reset"))

  -- Desktop
  hl.bind("1", function()
    hl.monitor(lm)
    hl.monitor(uw)
    hl.monitor(rm)
    hl.monitor({ output = tv.output, disabled = true })
    hl.dispatch(hl.dsp.submap("reset"))
  end)

  -- Desktop (UW disabled)
  hl.bind("2", function()
    hl.monitor(lm)
    hl.monitor({ output = uw.output, disabled = true })
    hl.monitor(rm)
    hl.monitor({ output = tv.output, disabled = true })
    hl.dispatch(hl.dsp.submap("reset"))
  end)

  -- TV
  hl.bind("3", function()
    hl.monitor(tv)
    hl.monitor({ output = lm.output, disabled = true })
    hl.monitor({ output = uw.output, disabled = true })
    hl.monitor({ output = rm.output, disabled = true })
    hl.dispatch(hl.dsp.submap("reset"))
  end)

  -- TV (HDR)
  hl.bind("4", function()
    hl.monitor(tv_hdr)
    hl.monitor({ output = lm.output, disabled = true })
    hl.monitor({ output = uw.output, disabled = true })
    hl.monitor({ output = rm.output, disabled = true })
    hl.dispatch(hl.dsp.submap("reset"))
  end)
end)

return M
