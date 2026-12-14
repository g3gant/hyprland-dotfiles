-- ==================================================
--  KoolDots (2026)
--  Project URL: https://github.com/LinuxBeginnings
--  License: GNU GPLv3
--  SPDX-License-Identifier: GPL-3.0-or-later
-- ==================================================

-- User settings overrides (auto-generated).
-- This file is intentionally split from other user overrides.
-- Add only user-specific Lua overrides here.
-- Example:
-- hl.config({ general = { gaps_in = 4, gaps_out = 8 } })

-- Source reference from UserSettings.conf (hyprlang):
-- dwindle {
-- pseudotile = yes
-- preserve_split = yes
-- special_scale_factor = 0.8
-- }
-- master {
-- new_status = master
-- new_on_top = 1
-- mfact = 0.5
-- }
-- general {
-- resize_on_border = true
-- layout = dwindle
-- }
-- input {
-- kb_layout = us,ru
-- kb_variant =
-- kb_model =
-- kb_options =
-- kb_rules =
-- repeat_rate = 30
-- repeat_delay = 500
-- sensitivity = 0 #mouse sensitivity
-- numlock_by_default = true
-- left_handed = false
-- follow_mouse = true
-- float_switch_override_focus = false
-- touchpad {
-- disable_while_typing = true
-- natural_scroll = false
-- clickfinger_behavior = false
-- middle_button_emulation = true
-- tap-to-click = true
-- drag_lock = false
-- }
-- touchdevice {
-- enabled = true
-- }
-- tablet {
-- transform = 0
-- left_handed = 0
-- }
-- }
-- gesture = 3, horizontal, workspace
-- gestures {
-- workspace_swipe_distance = 500
-- workspace_swipe_invert = true
-- workspace_swipe_min_speed_to_force = 30
-- workspace_swipe_cancel_ratio = 0.5
-- workspace_swipe_create_new = true
-- workspace_swipe_forever = true
-- }
-- misc {
-- disable_hyprland_logo = true
-- disable_splash_rendering = true
-- vfr = true
-- vrr = 2
-- mouse_move_enables_dpms = true
-- enable_swallow = true
-- swallow_regex = ^(kitty)$
-- focus_on_activate = false
-- initial_workspace_tracking = 0
-- middle_click_paste = false
-- }
-- binds {
-- workspace_back_and_forth = true
-- allow_workspace_cycles = true
-- pass_mouse_when_bound = false
-- }
-- xwayland {
-- enabled = true
-- force_zero_scaling = true
-- }
-- render {
-- direct_scanout = false
-- }
-- cursor {
-- sync_gsettings_theme = true
-- no_hardware_cursors = true
-- enable_hyprcursor = true
-- warp_on_change_workspace = 2
-- no_warps = true
-- }

hl.config({
  input = {
    kb_layout = "us",
    kb_variant = "",
    kb_model = "pc105+inet",
    kb_options = "",
    kb_rules = "",
    repeat_rate = 50,
    repeat_delay = 300,
    sensitivity = 0,
    numlock_by_default = true,
    left_handed = false,
    follow_mouse = 1,
    float_switch_override_focus = false,
    touchpad = {
      disable_while_typing = true,
      natural_scroll = true,
      clickfinger_behavior = false,
      middle_button_emulation = false,
      tap_to_click = true,
      drag_lock = false,
    },
    touchdevice = {
      enabled = true,
    },
    tablet = {
      transform = 0,
      left_handed = 0,
    },
  },
})
