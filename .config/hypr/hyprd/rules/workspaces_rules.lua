#!/usr/bin/env lua5.4
---@version 5.4
-- /qompassai/hyprland/hypr.d/rules/workspaces__rules.lua
-- Qompass AI Hyprland 0.55+ Workspace Lua Rules
-- Copyright (C) 2025 Qompass AI, All rights reserved
---------------------------------------------------------
---@source https://wiki.hypr.land/Configuring/Workspace-Rules/#rules | https://wiki.hypr.land/Configuring/Variables/#binds
hl.workspace_rule({
    workspace = 'w[tv1]s[false]',
    gaps_out = 0,
    gaps_in = 0,
})
hl.workspace_rule({
    workspace = 'f[1]s[false]',
    gaps_out = 0,
    gaps_in = 0,
})
-- The special workspace inset lives here in 0.57: the per-layout
-- special_scale_factor options (master/dwindle) are deprecated.
-- The dwindle value was 1.0 (no shrink), so this gaps_out is the whole
-- inset; the master value 0.5 was dormant (no workspace uses master)
-- and has no per-layout equivalent in the new system.
hl.workspace_rule({
    workspace = 'special:special',
    gaps_out = 30,
})
