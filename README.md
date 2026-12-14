# Hyprland dotfiles

A snapshot of a working Arch + Hyprland desktop, ready to restore on another machine.

- **Hyprland 0.57+ with Lua config only.** `hyprland.conf` is no longer supported.
- Based on [LinuxBeginnings/Hyprland-Dots](https://github.com/LinuxBeginnings/Hyprland-Dots) **v2.3.28.3** (commit `170b69b`, GPL-3.0), which forks JaKooLit's KoolDots, plus local customizations.
- This repo holds the **finished, working state**. It doesn't re-run upstream's `copy.sh`, which brings back known bugs (see below).

## Restore on a new machine

```sh
git clone <this repo> ~/src/hyprland-dotfiles
cd ~/src/hyprland-dotfiles
./install.sh            # asks before each phase; --yes to skip prompts
```

| Phase | What it does |
|---|---|
| Packages | `pacman -S --needed` from `packages/pacman.txt`. Bootstraps `yay` if needed, then installs `packages/aur.txt`, `flat-remix` and `bibata-cursor-theme-bin`. |
| Dotfiles | Moves existing `~/.config/<dir>` to `~/.config-backup-<timestamp>/`, then copies `config/*`. Also restores the wallpaper, waybar/rofi symlinks, `~/.themes`, `~/.zshrc`, oh-my-zsh and its plugins, and gsettings (GTK, icon and cursor theme, dark mode). |
| System (sudo) | SDDM theme `simple-sddm-2` and `/etc/sddm.conf.d/theme.conf.user`. Enables the services in `packages/services-system.txt`. |
| Checks | Fixes `keep_aspect_ratio = "on"` if present, then runs `Hyprland --verify-config`. |

Flags: `--no-packages`, `--no-system` (nothing that needs sudo), `--yes`.

**Edit `packages/aur.txt` before running.** It lists every AUR package on the original machine, including unrelated apps (DaVinci Resolve, Plasticity, ChatGPT, VS Code, snapd). `displaylink` and `evdi` are needed only for the DisplayLink monitors, and `spacenavd` only for the 3D mouse. `packages/pacman.txt` is likewise the full list of explicitly installed packages.

## Machine-specific things to check afterwards

- `config/hypr/UserConfigs/monitors.lua` sets up two DisplayLink outputs (`DVI-I-2` 1760x1440 and `DVI-I-1` 3360x1440) with a catch-all fallback. Change it for the new screens.
- `config/hypr/UserConfigs/user_laptops.lua` only matters on laptops.
- Only the current wallpaper (`wallpapers/Sun-Setting-Horizon.png`) is included. Copy the rest of `~/Pictures/wallpapers` (~800 MB) separately if you want them.

## Where to make changes

- Change **only** `~/.config/hypr/UserConfigs/*.lua`. Upstream's `copy.sh` overwrites `lua/`, `configs/` and `scripts/`.
- Rofi config is in `~/.config/hypr/rofi`, so a plain `rofi` run is unthemed.
- The wallpaper daemon is `awww`, the renamed `swww`.

## Local customizations, compared with upstream

- `user_keybinds.lua` contains only: unbind SUPER+G, CTRL+SUPER+F → fullscreen 1, SUPER+Z → pypr zoom. The converter's duplicated stock binds were removed.
- `user_startup.lua` is cut down to MonitorWatcher, ags, blueman-applet and pypr. The system `lua/startup.lua` starts everything else.
- The PiP window rule uses `keep_aspect_ratio = true`. The converter's `"on"` breaks `--verify-config`.
- Two YT Music entries are added to `hypr/rofi/online_music.list`.
- Keyboard model is `pc105+inet`, and `QT_QUICK_CONTROLS_STYLE=org.hyprland.style`. See `patches/upstream-local.diff`.

## If you rerun upstream's `copy.sh --upgrade`

It re-runs the Lua converter. Afterwards:
1. Search for `keep_aspect_ratio = "on"` and change it to `true`.
2. Check `user_keybinds.lua` and `user_startup.lua` for duplicated stock entries.
3. Run `Hyprland --verify-config`.

## Keeping this repo up to date

```sh
./capture.sh && git diff --stat && git commit -am "sync"
```

`capture.sh` copies live → repo using the list of folders and exclusions in `lib.sh`. Backups, legacy configs, runtime state, and links that point to absolute paths are left out.

## License

GPL-3.0-or-later (see `LICENSE.md`), inherited from [LinuxBeginnings/Hyprland-Dots](https://github.com/LinuxBeginnings/Hyprland-Dots) / JaKooLit's KoolDots. The SDDM theme in `system/sddm/simple-sddm-2` keeps its own license (`system/sddm/simple-sddm-2/LICENSE`).
