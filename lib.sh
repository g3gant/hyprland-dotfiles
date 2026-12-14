# Shared lists for capture.sh / install.sh
CONFIG_DIRS=(ags btop cava fastfetch ghostty hypr Kvantum nwg-dock-hyprland qt5ct qt6ct
             quickshell starship swappy swaync systemd waybar-weather wezterm wlogout yazi
             kitty gtk-3.0 gtk-4.0)

# Backups, legacy leftovers and per-machine runtime state that must not travel.
# Patterns are anchored at ~/.config/.
EXCLUDES=(
  '*.bak-dupes' '*.bak-pre-*'
  '/hypr/UserScripts-old-v2.3.9/' 'LegacyConfigs/'
  '/hypr/.initial_startup_done'
  '/hypr/rofi/.current_wallpaper*'
  '/hypr/wallpaper_effects/.wallpaper_*'
  '/hypr/UserConfigs/lid_state.conf'
  '/hypr/UserConfigs/.display-profile-*'
  '/hypr/waybar/config' '/hypr/waybar/style.css'   # absolute symlinks, recreated by install.sh
)

WALLPAPER=Sun-Setting-Horizon.png
WAYBAR_CONFIG='configs/[TOP] Default Laptop'
WAYBAR_STYLE='style/[Dark] Latte-Wallust combined.css'

rsync_filters() {
  local f
  for f in "${EXCLUDES[@]}"; do printf -- '--exclude=%s\n' "$f"; done
  for f in "${CONFIG_DIRS[@]}"; do printf -- '--include=/%s/\n' "$f"; done
  printf -- '--exclude=/*\n'
}
