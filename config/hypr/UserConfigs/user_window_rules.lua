-- ==================================================
--  KoolDots (2026)
--  Project URL: https://github.com/LinuxBeginnings
--  License: GNU GPLv3
--  SPDX-License-Identifier: GPL-3.0-or-later
-- ==================================================

-- User window rule overrides (auto-generated).
-- Add your own rules with apply_window_rule({...})
-- Example:
-- apply_window_rule({
--   name = "My Float Rule",
--   match = { class = "^pavucontrol$" },
--   float = true,
--   center = true,
-- })

local user_window_rules_helper = nil
do
  local source = (debug.getinfo(1, "S") or {}).source or ""
  local source_path = source:match("^@(.+)$")
  local source_dir = source_path and source_path:match("^(.*)/[^/]+$") or nil
  local home = os.getenv("HOME") or ""
  local candidate_paths = {
    source_dir and (source_dir .. "/../lua/user_window_rules_helper.lua") or nil,
    home ~= "" and (home .. "/.config/hypr/lua/user_window_rules_helper.lua") or nil,
    home ~= "" and (home .. "/.config/hypr/user_window_rules_helper.lua") or nil,
  }

  local tried_paths = {}
  for _, helper_path in ipairs(candidate_paths) do
    if helper_path then
      table.insert(tried_paths, helper_path)
      local f = io.open(helper_path, "r")
      if f then
        f:close()
        local loaded_ok, loaded_helpers = pcall(dofile, helper_path)
        if loaded_ok and type(loaded_helpers) == "table" and loaded_helpers.apply_window_rule then
          user_window_rules_helper = loaded_helpers
          break
        end
      end
    end
  end

  if not user_window_rules_helper then
    error("Failed to load user_window_rules_helper.lua from: " .. table.concat(tried_paths, ", "))
  end
end
local apply_window_rule = user_window_rules_helper.apply_window_rule

-- Converted from WindowRules.conf
apply_window_rule({
  name = "user-window-windowrule-001",
  match = {
    class = "^(pavucontrol|org.pulseaudio.pavucontrol|com.saivert.pwvucontrol)$",
  },
  center = true,
})

apply_window_rule({
  name = "user-window-windowrule-002",
  match = {
    class = "^([Ww]hatsapp-for-linux)$",
  },
  center = true,
})

apply_window_rule({
  name = "user-window-windowrule-003",
  match = {
    class = "^([Ff]erdium)$",
  },
  center = true,
})

apply_window_rule({
  name = "user-window-windowrule-004",
  match = {
    class = "([Tt]hunar)",
    title = "(File Operation Progress)",
  },
  center = true,
})

apply_window_rule({
  name = "user-window-windowrule-005",
  match = {
    class = "([Tt]hunar)",
    title = "(Confirm to replace files)",
  },
  center = true,
})

apply_window_rule({
  name = "user-window-windowrule-006",
  match = {
    title = "^(ROG Control)$",
  },
  center = true,
})

apply_window_rule({
  name = "user-window-windowrule-007",
  match = {
    title = "^(Keybindings)$",
  },
  center = true,
})

apply_window_rule({
  name = "user-window-windowrule-008",
  match = {
    title = "^(Picture-in-Picture)$",
  },
  move = "72% 7%",
})

apply_window_rule({
  name = "user-window-windowrule-009",
  match = {
    fullscreen = 1,
  },
  idle_inhibit = "fullscreen",
})

apply_window_rule({
  name = "user-window-windowrule-010",
  match = {
    class = "^([Tt]hunderbird)$",
  },
  workspace = 1,
})

apply_window_rule({
  name = "user-window-windowrule-011",
  match = {
    class = "^(eu.betterbird.Betterbird)$",
  },
  workspace = 1,
})

apply_window_rule({
  name = "user-window-windowrule-012",
  match = {
    class = "^(org.gnome.Evolution)$",
  },
  workspace = 1,
})

apply_window_rule({
  name = "user-window-windowrule-013",
  match = {
    class = "^([Ff]irefox|org.mozilla.firefox|[Ff]irefox-esr)$",
  },
  workspace = 2,
})

apply_window_rule({
  name = "user-window-windowrule-014",
  match = {
    class = "^([Mm]icrosoft-edge(-stable|-beta|-dev|-unstable)?)$",
  },
  workspace = 2,
})

apply_window_rule({
  name = "user-window-windowrule-015",
  match = {
    class = "^([Gg]oogle-chrome(-beta|-dev|-unstable)?)$",
  },
  workspace = 2,
})

apply_window_rule({
  name = "user-window-windowrule-016",
  match = {
    class = "^([Tt]horium-browser|[Cc]achy-browser)$",
  },
  workspace = 2,
})

apply_window_rule({
  name = "user-window-windowrule-017",
  match = {
    class = "^(com.obsproject.Studio)$",
  },
  workspace = 4,
})

apply_window_rule({
  name = "user-window-windowrule-018",
  match = {
    class = "^([Ss]team)$",
  },
  workspace = 5,
})

apply_window_rule({
  name = "user-window-windowrule-019",
  match = {
    class = "^([Ll]utris)$",
  },
  workspace = 5,
})

apply_window_rule({
  name = "user-window-windowrule-020",
  match = {
    class = "^([Dd]iscord|[Ww]ebCord|[Vv]esktop)$",
  },
  workspace = 7,
})

apply_window_rule({
  name = "user-window-windowrule-021",
  match = {
    class = "^([Ff]erdium)$",
  },
  workspace = 7,
})

apply_window_rule({
  name = "user-window-windowrule-022",
  match = {
    class = "^([Ww]hatsapp-for-linux)$",
  },
  workspace = 7,
})

apply_window_rule({
  name = "user-window-windowrule-023",
  match = {
    class = "^(teams-for-linux)$",
  },
  workspace = 7,
})

apply_window_rule({
  name = "user-window-windowrule-024",
  match = {
    class = "^(virt-manager)$",
  },
  workspace = "6 silent",
})

apply_window_rule({
  name = "user-window-windowrule-025",
  match = {
    class = "^(.virt-manager-wrapped)$",
  },
  workspace = "6 silent",
})

apply_window_rule({
  name = "user-window-windowrule-026",
  match = {
    class = "^([Aa]udacious)$",
  },
  workspace = "9 silent",
})

apply_window_rule({
  name = "user-window-windowrule-027",
  match = {
    class = "^(org.kde.polkit-kde-authentication-agent-1)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-028",
  match = {
    class = "([Zz]oom|onedriver|onedriver-launcher)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-029",
  match = {
    class = "([Tt]hunar)",
    title = "(File Operation Progress)",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-030",
  match = {
    class = "([Tt]hunar)",
    title = "(Confirm to replace files)",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-031",
  match = {
    class = "(xdg-desktop-portal-gtk)",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-032",
  match = {
    class = "(org.gnome.Calculator)",
    title = "(Calculator)",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-033",
  match = {
    class = "(codium|codium-url-handler|VSCodium|code-oss)",
    title = "(Add Folder to Workspace)",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-034",
  match = {
    class = "(electron)",
    title = "(Add Folder to Workspace)",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-035",
  match = {
    class = "^([Rr]ofi)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-036",
  match = {
    class = "^(eog|org.gnome.Loupe)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-037",
  match = {
    class = "^(pavucontrol|org.pulseaudio.pavucontrol|com.saivert.pwvucontrol)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-038",
  match = {
    class = "^(nwg-look|qt5ct|qt6ct)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-039",
  match = {
    class = "^(mpv|com.github.rafostar.Clapper)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-040",
  match = {
    class = "^(nm-applet|nm-connection-editor|blueman-manager)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-041",
  match = {
    class = "^(gnome-system-monitor|org.gnome.SystemMonitor|io.missioncenter.MissionCenter)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-042",
  match = {
    class = "^([Yy]ad)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-043",
  match = {
    class = "^(wihotspot(-gui)?)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-044",
  match = {
    class = "^(evince)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-045",
  match = {
    class = "^(file-roller|org.gnome.FileRoller)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-046",
  match = {
    class = "^([Bb]aobab|org.gnome.[Bb]aobab)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-047",
  match = {
    title = "(Kvantum Manager)",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-048",
  match = {
    class = "^([Ss]team)$",
    title = "^((?![Ss]team).*|[Ss]team [Ss]ettings)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-049",
  match = {
    class = "^([Qq]alculate-gtk)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-050",
  match = {
    class = "^([Ff]erdium)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-051",
  match = {
    title = "^(Picture-in-Picture)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-052",
  match = {
    title = "^(ROG Control)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-053",
  match = {
    title = "^(hyprgui)$",
  },
  float = true,
})

apply_window_rule({
  name = "user-window-windowrule-054",
  match = {
    class = "^([Rr]ofi)$",
  },
  opacity = "0.9 0.6",
})

apply_window_rule({
  name = "user-window-windowrule-055",
  match = {
    class = "^(Brave-browser(-beta|-dev)?)$",
  },
  opacity = "0.9 0.7",
})

apply_window_rule({
  name = "user-window-windowrule-056",
  match = {
    class = "^([Ff]irefox|org.mozilla.firefox|[Ff]irefox-esr)$",
  },
  opacity = "0.9 0.7",
})

apply_window_rule({
  name = "user-window-windowrule-057",
  match = {
    class = "^(zen-alpha)$",
  },
  opacity = "0.9 0.7",
})

apply_window_rule({
  name = "user-window-windowrule-058",
  match = {
    class = "^([Tt]horium-browser|[Cc]achy-browser)$",
  },
  opacity = "0.9 0.6",
})

apply_window_rule({
  name = "user-window-windowrule-059",
  match = {
    class = "^([Mm]icrosoft-edge(-stable|-beta|-dev|-unstable)?)$",
  },
  opacity = "0.9 0.8",
})

apply_window_rule({
  name = "user-window-windowrule-060",
  match = {
    class = "^(google-chrome(-beta|-dev|-unstable)?)$",
  },
  opacity = "0.9 0.8",
})

apply_window_rule({
  name = "user-window-windowrule-061",
  match = {
    class = "^(chrome-.+-Default)$",
  },
  opacity = "0.94 0.86",
})

apply_window_rule({
  name = "user-window-windowrule-062",
  match = {
    class = "^([Tt]hunar|org.gnome.Nautilus)$",
  },
  opacity = "0.9 0.8",
})

apply_window_rule({
  name = "user-window-windowrule-063",
  match = {
    class = "^(pcmanfm-qt)$",
  },
  opacity = "0.8 0.6",
})

apply_window_rule({
  name = "user-window-windowrule-064",
  match = {
    class = "^(gedit|org.gnome.TextEditor|mousepad)$",
  },
  opacity = "0.8 0.7",
})

apply_window_rule({
  name = "user-window-windowrule-065",
  match = {
    class = "^(deluge)$",
  },
  opacity = "0.9 0.8",
})

apply_window_rule({
  name = "user-window-windowrule-066",
  match = {
    class = "^(Alacritty|kitty|kitty-dropterm)$",
  },
  opacity = "0.8 0.7",
})

apply_window_rule({
  name = "user-window-windowrule-067",
  match = {
    class = "^(VSCodium|codium-url-handler|code-oss)$",
  },
  opacity = "0.9 0.7",
})

apply_window_rule({
  name = "user-window-windowrule-068",
  match = {
    class = "^(nwg-look|qt5ct|qt6ct|[Yy]ad)$",
  },
  opacity = "0.9 0.8",
})

apply_window_rule({
  name = "user-window-windowrule-069",
  match = {
    title = "(Kvantum Manager)",
  },
  opacity = "0.9 0.8",
})

apply_window_rule({
  name = "user-window-windowrule-070",
  match = {
    class = "^(com.obsproject.Studio)$",
  },
  opacity = "0.9 0.7",
})

apply_window_rule({
  name = "user-window-windowrule-071",
  match = {
    class = "^([Aa]udacious)$",
  },
  opacity = "0.9 0.7",
})

apply_window_rule({
  name = "user-window-windowrule-072",
  match = {
    class = "^(VSCode|code-url-handler)$",
  },
  opacity = "0.9 0.8",
})

apply_window_rule({
  name = "user-window-windowrule-073",
  match = {
    class = "^(jetbrains-.+)$",
  },
  opacity = "0.9 0.8",
})

apply_window_rule({
  name = "user-window-windowrule-074",
  match = {
    class = "^([Dd]iscord|[Vv]esktop)$",
  },
  opacity = "0.94 0.86",
})

apply_window_rule({
  name = "user-window-windowrule-075",
  match = {
    class = "^(org.telegram.desktop|io.github.tdesktop_x64.TDesktop)$",
  },
  opacity = "0.9 0.8",
})

apply_window_rule({
  name = "user-window-windowrule-076",
  match = {
    class = "^(im.riot.Riot)$",
  },
  opacity = "0.9 0.8",
})

apply_window_rule({
  name = "user-window-windowrule-077",
  match = {
    class = "^(gnome-disks|evince|wihotspot(-gui)?|org.gnome.baobab)$",
  },
  opacity = "0.94 0.86",
})

apply_window_rule({
  name = "user-window-windowrule-078",
  match = {
    class = "^(file-roller|org.gnome.FileRoller)$",
  },
  opacity = "0.9 0.8",
})

apply_window_rule({
  name = "user-window-windowrule-079",
  match = {
    class = "^(app.drey.Warp)$",
  },
  opacity = "0.8 0.7",
})

apply_window_rule({
  name = "user-window-windowrule-080",
  match = {
    class = "^(seahorse)$",
  },
  opacity = "0.9 0.8",
})

apply_window_rule({
  name = "user-window-windowrule-081",
  match = {
    class = "^(gnome-system-monitor|org.gnome.SystemMonitor|io.missioncenter.MissionCenter)$",
  },
  opacity = "0.82 0.75",
})

apply_window_rule({
  name = "user-window-windowrule-082",
  match = {
    class = "^(xdg-desktop-portal-gtk)$",
  },
  opacity = "0.9 0.8",
})

apply_window_rule({
  name = "user-window-windowrule-083",
  match = {
    class = "^([Ww]hatsapp-for-linux)$",
  },
  opacity = "0.9 0.7",
})

apply_window_rule({
  name = "user-window-windowrule-084",
  match = {
    class = "^([Ff]erdium)$",
  },
  opacity = "0.9 0.7",
})

apply_window_rule({
  name = "user-window-windowrule-085",
  match = {
    title = "^(Picture-in-Picture)$",
  },
  opacity = "0.95 0.75",
})

apply_window_rule({
  name = "user-window-windowrule-086",
  match = {
    class = "^(gnome-system-monitor|org.gnome.SystemMonitor|io.missioncenter.MissionCenter)$",
  },
  size = "70% 70%",
})

apply_window_rule({
  name = "user-window-windowrule-087",
  match = {
    class = "^(xdg-desktop-portal-gtk)$",
  },
  size = "70% 70%",
})

apply_window_rule({
  name = "user-window-windowrule-088",
  match = {
    title = "(Kvantum Manager)",
  },
  size = "60% 70%",
})

apply_window_rule({
  name = "user-window-windowrule-089",
  match = {
    class = "^(qt6ct)$",
  },
  size = "60% 70%",
})

apply_window_rule({
  name = "user-window-windowrule-090",
  match = {
    class = "^(evince|wihotspot(-gui)?)$",
  },
  size = "70% 70%",
})

apply_window_rule({
  name = "user-window-windowrule-091",
  match = {
    class = "^(file-roller|org.gnome.FileRoller)$",
  },
  size = "60% 70%",
})

apply_window_rule({
  name = "user-window-windowrule-092",
  match = {
    class = "^([Ww]hatsapp-for-linux)$",
  },
  size = "60% 70%",
})

apply_window_rule({
  name = "user-window-windowrule-093",
  match = {
    class = "^([Ff]erdium)$",
  },
  size = "60% 70%",
})

apply_window_rule({
  name = "user-window-windowrule-094",
  match = {
    title = "^(ROG Control)$",
  },
  size = "60% 70%",
})

apply_window_rule({
  name = "user-window-windowrule-095",
  match = {
    title = "^(hyprgui)$",
  },
  size = "60% 70%",
})

apply_window_rule({
  name = "user-window-windowrule-096",
  match = {
    title = "^(Picture-in-Picture)$",
  },
  pin = true,
})

apply_window_rule({
  name = "user-window-windowrule-097",
  match = {
    title = "^(Picture-in-Picture)$",
  },
  keep_aspect_ratio = true,
})
