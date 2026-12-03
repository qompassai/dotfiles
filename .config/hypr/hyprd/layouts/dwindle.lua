#!/usr/bin/env lua5.4
---@version 5.4
-- /qompassai/hyprland/hypr.d/layouts/dwindle.lua
-- Qompass AI Hyprland 0.55+ Layout Dwindle Config
-- Copyright (C) 2025 Qompass AI, All rights reserved
-- ###################################################
hl.config({
    dwindle = {
        default_split_ratio = 1.0,
        force_split = 2,
        permanent_direction_override = false,
        precise_mouse_move = false,
        preserve_split = true,
        -- pseudotile = true,
        --  single_window_aspect_ratio = '0 0',
        --single_window_aspect_ratio_tolerance = 0.1,
        smart_resizing = false,
        smart_split = true,
        split_bias = 0,
        split_width_multiplier = 1.0,
        use_active_for_splits = true,
    },
})
