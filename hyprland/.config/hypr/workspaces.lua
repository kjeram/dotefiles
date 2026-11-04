local M = require("~/.config/hypr/monitors.lua")

-- NOTE: waybar is alergic to non-numeric workspace ids

-- row 1
local ws_1 = { workspace = "1", default_name = "1", monitor = M.uw}
local ws_2 = { workspace = "2", default_name = "2", monitor = M.uw}
local ws_3 = { workspace = "3", default_name = "3", monitor = M.uw}
local ws_4 = { workspace = "4", default_name = "4", monitor = M.uw}

-- Extra
local ws_5 = { workspace = "5", default_name = "5"}
local ws_6 = { workspace = "6", default_name = "6"}
local ws_7 = { workspace = "7", default_name = "7"}
local ws_8 = { workspace = "8", default_name = "8"}
local ws_9 = { workspace = "9", default_name = "9"}

-- row 2
local ws_q = { workspace = "10", default_name = "Q", monitor = M.lm}
local ws_w = { workspace = "11", default_name = "W", monitor = M.lm}
local ws_e = { workspace = "12", default_name = "E", monitor = M.rm}
local ws_r = { workspace = "13", default_name = "R", monitor = M.rm}

-- row 3
local ws_a = { workspace = "14", default_name = "A", monitor = M.lm}
local ws_s = { workspace = "15", default_name = "S", monitor = M.lm}
local ws_d = { workspace = "16", default_name = "D", monitor = M.rm}
local ws_f = { workspace = "17", default_name = "F", monitor = M.rm}

hl.workspace_rule(ws_1)
hl.workspace_rule(ws_2)
hl.workspace_rule(ws_3)
hl.workspace_rule(ws_4)

hl.workspace_rule(ws_5)
hl.workspace_rule(ws_6)
hl.workspace_rule(ws_7)
hl.workspace_rule(ws_8)
hl.workspace_rule(ws_9)

hl.workspace_rule(ws_q)
hl.workspace_rule(ws_w)
hl.workspace_rule(ws_e)
hl.workspace_rule(ws_r)

hl.workspace_rule(ws_a)
hl.workspace_rule(ws_s)
hl.workspace_rule(ws_d)
hl.workspace_rule(ws_f)

-- Switch to workspace
hl.bind("SUPER + 1", hl.dsp.focus({ workspace = ws_1.workspace }))
hl.bind("SUPER + 2", hl.dsp.focus({ workspace = ws_2.workspace }))
hl.bind("SUPER + 3", hl.dsp.focus({ workspace = ws_3.workspace }))
hl.bind("SUPER + 4", hl.dsp.focus({ workspace = ws_4.workspace }))

hl.bind("SUPER + 5", hl.dsp.focus({ workspace = ws_5.workspace }))
hl.bind("SUPER + 6", hl.dsp.focus({ workspace = ws_6.workspace }))
hl.bind("SUPER + 7", hl.dsp.focus({ workspace = ws_7.workspace }))
hl.bind("SUPER + 8", hl.dsp.focus({ workspace = ws_8.workspace }))
hl.bind("SUPER + 9", hl.dsp.focus({ workspace = ws_9.workspace }))

hl.bind("SUPER + q", hl.dsp.focus({ workspace = ws_q.workspace }))
hl.bind("SUPER + w", hl.dsp.focus({ workspace = ws_w.workspace }))
hl.bind("SUPER + e", hl.dsp.focus({ workspace = ws_e.workspace }))
hl.bind("SUPER + r", hl.dsp.focus({ workspace = ws_r.workspace }))

hl.bind("SUPER + a", hl.dsp.focus({ workspace = ws_a.workspace }))
hl.bind("SUPER + s", hl.dsp.focus({ workspace = ws_s.workspace }))
hl.bind("SUPER + d", hl.dsp.focus({ workspace = ws_d.workspace }))
hl.bind("SUPER + f", hl.dsp.focus({ workspace = ws_f.workspace }))

-- move focused container to workspace
hl.bind("SUPER + SHIFT + 1", hl.dsp.window.move({ workspace = ws_1.workspace, follow = false }))
hl.bind("SUPER + SHIFT + 2", hl.dsp.window.move({ workspace = ws_2.workspace, follow = false }))
hl.bind("SUPER + SHIFT + 3", hl.dsp.window.move({ workspace = ws_3.workspace, follow = false }))
hl.bind("SUPER + SHIFT + 4", hl.dsp.window.move({ workspace = ws_4.workspace, follow = false }))

hl.bind("SUPER + SHIFT + 5", hl.dsp.window.move({ workspace = ws_5.workspace, follow = false }))
hl.bind("SUPER + SHIFT + 6", hl.dsp.window.move({ workspace = ws_6.workspace, follow = false }))
hl.bind("SUPER + SHIFT + 7", hl.dsp.window.move({ workspace = ws_7.workspace, follow = false }))
hl.bind("SUPER + SHIFT + 8", hl.dsp.window.move({ workspace = ws_8.workspace, follow = false }))
hl.bind("SUPER + SHIFT + 9", hl.dsp.window.move({ workspace = ws_9.workspace, follow = false }))

hl.bind("SUPER + SHIFT + q", hl.dsp.window.move({ workspace = ws_q.workspace, follow = false }))
hl.bind("SUPER + SHIFT + w", hl.dsp.window.move({ workspace = ws_w.workspace, follow = false }))
hl.bind("SUPER + SHIFT + e", hl.dsp.window.move({ workspace = ws_e.workspace, follow = false }))
hl.bind("SUPER + SHIFT + r", hl.dsp.window.move({ workspace = ws_r.workspace, follow = false }))

hl.bind("SUPER + SHIFT + a", hl.dsp.window.move({ workspace = ws_a.workspace, follow = false }))
hl.bind("SUPER + SHIFT + s", hl.dsp.window.move({ workspace = ws_s.workspace, follow = false }))
hl.bind("SUPER + SHIFT + d", hl.dsp.window.move({ workspace = ws_d.workspace, follow = false }))
hl.bind("SUPER + SHIFT + f", hl.dsp.window.move({ workspace = ws_f.workspace, follow = false }))

-- move focused containter to workspace and move to workspace
hl.bind("SUPER + CONTROL + 1", hl.dsp.window.move({ workspace = ws_1.workspace, follow = true }))
hl.bind("SUPER + CONTROL + 2", hl.dsp.window.move({ workspace = ws_2.workspace, follow = true }))
hl.bind("SUPER + CONTROL + 3", hl.dsp.window.move({ workspace = ws_3.workspace, follow = true }))
hl.bind("SUPER + CONTROL + 4", hl.dsp.window.move({ workspace = ws_4.workspace, follow = true }))

hl.bind("SUPER + CONTROL + 5", hl.dsp.window.move({ workspace = ws_5.workspace, follow = true }))
hl.bind("SUPER + CONTROL + 6", hl.dsp.window.move({ workspace = ws_6.workspace, follow = true }))
hl.bind("SUPER + CONTROL + 7", hl.dsp.window.move({ workspace = ws_7.workspace, follow = true }))
hl.bind("SUPER + CONTROL + 8", hl.dsp.window.move({ workspace = ws_8.workspace, follow = true }))
hl.bind("SUPER + CONTROL + 9", hl.dsp.window.move({ workspace = ws_9.workspace, follow = true }))

hl.bind("SUPER + CONTROL + q", hl.dsp.window.move({ workspace = ws_q.workspace, follow = true }))
hl.bind("SUPER + CONTROL + w", hl.dsp.window.move({ workspace = ws_w.workspace, follow = true }))
hl.bind("SUPER + CONTROL + e", hl.dsp.window.move({ workspace = ws_e.workspace, follow = true }))
hl.bind("SUPER + CONTROL + r", hl.dsp.window.move({ workspace = ws_r.workspace, follow = true }))

hl.bind("SUPER + CONTROL + a", hl.dsp.window.move({ workspace = ws_a.workspace, follow = true }))
hl.bind("SUPER + CONTROL + s", hl.dsp.window.move({ workspace = ws_s.workspace, follow = true }))
hl.bind("SUPER + CONTROL + d", hl.dsp.window.move({ workspace = ws_d.workspace, follow = true }))
hl.bind("SUPER + CONTROL + f", hl.dsp.window.move({ workspace = ws_f.workspace, follow = true }))

-- Swap workspaces
-- TODO: manual review (unknown dispatcher: movecurrentworkspacetomonitor)
-- hl.bind("$mod + less", hl.dsp.movecurrentworkspacetomonitor("local_var_M.lm"))
-- TODO: manual review (unknown dispatcher: movecurrentworkspacetomonitor)
-- hl.bind("$mod + SHIFT + less", hl.dsp.movecurrentworkspacetomonitor("local_var_M.rm"))

-- hl.bind("SUPER + ALT + less", hl.dsp.exec_cmd("hyprctl --batch '\
--   dispatch moveworkspacetomonitor 1 " .. M.tv .. " ; \
--   dispatch moveworkspacetomonitor 2 " .. M.tv .. " ; \
--   dispatch moveworkspacetomonitor 3 " .. M.tv .. " ; \
--   dispatch moveworkspacetomonitor 4 " .. M.tv .. " ; \
--   dispatch moveworkspacetomonitor Q " .. M.tv .. " ; \
--   dispatch moveworkspacetomonitor W " .. M.tv .. " ; \
--   dispatch moveworkspacetomonitor E " .. M.tv .. " ; \
--   dispatch moveworkspacetomonitor R " .. M.tv .. " ; \
--   dispatch moveworkspacetomonitor A " .. M.tv .. " ; \
--   dispatch moveworkspacetomonitor S " .. M.tv .. " ; \
--   dispatch moveworkspacetomonitor D " .. M.tv .. " ; \
--   dispatch moveworkspacetomonitor F " .. M.tv
-- ))
--
-- hl.bind("SUPER + CONTROL + less", hl.dsp.exec_cmd("hyprctl --batch '\
--   dispatch moveworkspacetomonitor 1 " .. M.lm .. " ; \
--   dispatch moveworkspacetomonitor 2 " .. M.lm .. " ; \
--   dispatch moveworkspacetomonitor 3 " .. M.rm .. " ; \
--   dispatch moveworkspacetomonitor 4 " .. M.rm .. " ; \
--   dispatch moveworkspacetomonitor Q " .. M.lm .. " ; \
--   dispatch moveworkspacetomonitor W " .. M.lm .. " ; \
--   dispatch moveworkspacetomonitor E " .. M.rm .. " ; \
--   dispatch moveworkspacetomonitor R " .. M.rm .. " ; \
--   dispatch moveworkspacetomonitor A " .. M.lm .. " ; \
--   dispatch moveworkspacetomonitor S " .. M.lm .. " ; \
--   dispatch moveworkspacetomonitor D " .. M.rm .. " ; \
--   dispatch moveworkspacetomonitor F " .. M.rm
-- ))
