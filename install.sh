#!/usr/bin/env bash
# Restore this Hyprland setup onto an Arch machine (repo -> live).
#
#   ./install.sh               everything: packages, dotfiles, themes, SDDM, services
#   ./install.sh --no-packages skip pacman/yay
#   ./install.sh --no-system   skip anything that needs sudo (packages, SDDM, services)
#   ./install.sh --yes         don't ask before each phase
#
# Existing ~/.config/<dir> folders are moved to ~/.config-backup-<timestamp>/ first.
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"
source "$REPO/lib.sh"

DO_PACKAGES=1 DO_SYSTEM=1 ASSUME_YES=0
for a in "$@"; do
  case "$a" in
    --no-packages) DO_PACKAGES=0 ;;
    --no-system)   DO_SYSTEM=0; DO_PACKAGES=0 ;;
    --yes|-y)      ASSUME_YES=1 ;;
    -h|--help)     sed -n '2,9p' "$0"; exit 0 ;;
    *) echo "unknown option: $a" >&2; exit 1 ;;
  esac
done

say()  { printf '\n\033[1;34m::\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m!!\033[0m %s\n' "$*" >&2; }
ask()  { [ "$ASSUME_YES" = 1 ] && return 0; read -rp "$1 [Y/n] " r; [[ -z "$r" || "$r" =~ ^[Yy] ]]; }

CFG="$HOME/.config"
TS="$(date +%Y%m%d-%H%M%S)"
BACKUP="$HOME/.config-backup-$TS"

# ---------------------------------------------------------------- packages
if [ "$DO_PACKAGES" = 1 ] && ask "Install packages (pacman + AUR via yay)?"; then
  command -v pacman >/dev/null || { echo "This script targets Arch Linux." >&2; exit 1; }
  say "pacman packages"
  sudo pacman -Syu --needed - < "$REPO/packages/pacman.txt"

  if ! command -v yay >/dev/null; then
    say "bootstrapping yay"
    sudo pacman -S --needed git base-devel
    tmp="$(mktemp -d)"; git clone https://aur.archlinux.org/yay-bin.git "$tmp/yay-bin"
    (cd "$tmp/yay-bin" && makepkg -si --noconfirm); rm -rf "$tmp"
  fi
  say "AUR packages (edit packages/aur.txt to drop ones you don't want)"
  grep -vE '^(yay)$' "$REPO/packages/aur.txt" | yay -S --needed - || warn "some AUR packages failed; continuing"
  say "icon + cursor themes"
  yay -S --needed flat-remix bibata-cursor-theme-bin || warn "theme packages failed; continuing"
fi

# ---------------------------------------------------------------- dotfiles
if ask "Install dotfiles into ~/.config (existing dirs are backed up to $BACKUP)?"; then
  say "backing up and copying ~/.config dirs"
  mkdir -p "$CFG"
  for d in "${CONFIG_DIRS[@]}"; do
    [ -d "$REPO/config/$d" ] || continue
    if [ -e "$CFG/$d" ]; then mkdir -p "$BACKUP"; mv "$CFG/$d" "$BACKUP/"; fi
    cp -a "$REPO/config/$d" "$CFG/$d"
  done

  say "wallpaper + runtime links"
  WP_DIR="$HOME/Pictures/wallpapers"; mkdir -p "$WP_DIR"
  cp -n "$REPO/wallpapers/$WALLPAPER" "$WP_DIR/" || true
  ln -sfn "$WP_DIR/$WALLPAPER" "$CFG/hypr/rofi/.current_wallpaper"
  ln -sfn "$WP_DIR/$WALLPAPER" "$CFG/hypr/rofi/.current_wallpaper_focused"
  mkdir -p "$CFG/hypr/wallpaper_effects"
  cp -f "$WP_DIR/$WALLPAPER" "$CFG/hypr/wallpaper_effects/.wallpaper_current"
  cp -f "$WP_DIR/$WALLPAPER" "$CFG/hypr/wallpaper_effects/.wallpaper_modified"
  ln -sfn "$CFG/hypr/waybar/$WAYBAR_CONFIG" "$CFG/hypr/waybar/config"
  ln -sfn "$CFG/hypr/waybar/$WAYBAR_STYLE"  "$CFG/hypr/waybar/style.css"

  say "GTK themes, .zshrc"
  mkdir -p "$HOME/.themes"; cp -a "$REPO/home/.themes/." "$HOME/.themes/"
  if [ -f "$HOME/.zshrc" ] && ! cmp -s "$HOME/.zshrc" "$REPO/home/.zshrc"; then
    mkdir -p "$BACKUP"; cp -a "$HOME/.zshrc" "$BACKUP/.zshrc"
  fi
  cp -f "$REPO/home/.zshrc" "$HOME/.zshrc"
  if [ ! -d "$HOME/.oh-my-zsh" ] && command -v git >/dev/null; then
    say "oh-my-zsh + plugins"
    git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
  fi
  if [ -d "$HOME/.oh-my-zsh" ]; then
    P="$HOME/.oh-my-zsh/custom/plugins"
    [ -d "$P/zsh-autosuggestions" ] || git clone --depth 1 https://github.com/zsh-users/zsh-autosuggestions "$P/zsh-autosuggestions"
    [ -d "$P/zsh-syntax-highlighting" ] || git clone --depth 1 https://github.com/zsh-users/zsh-syntax-highlighting "$P/zsh-syntax-highlighting"
  fi

  if command -v gsettings >/dev/null; then
    say "gsettings"
    gsettings set org.gnome.desktop.interface gtk-theme    'Flat-Remix-GTK-Blue-Dark' || true
    gsettings set org.gnome.desktop.interface icon-theme   'Flat-Remix-Blue-Dark'     || true
    gsettings set org.gnome.desktop.interface cursor-theme 'Bibata-Modern-Ice'        || true
    gsettings set org.gnome.desktop.interface cursor-size  24                         || true
    gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'              || true
  fi
fi

# ---------------------------------------------------------------- system
if [ "$DO_SYSTEM" = 1 ] && ask "Install SDDM theme and enable services (sudo)?"; then
  say "SDDM theme simple-sddm-2"
  sudo mkdir -p /usr/share/sddm/themes /etc/sddm.conf.d
  sudo rm -rf /usr/share/sddm/themes/simple-sddm-2
  sudo cp -a "$REPO/system/sddm/simple-sddm-2" /usr/share/sddm/themes/
  sudo cp -f "$REPO/system/sddm/theme.conf.user" /etc/sddm.conf.d/theme.conf.user

  say "system services"
  while read -r u; do
    [ -n "$u" ] || continue
    systemctl cat "$u" >/dev/null 2>&1 && sudo systemctl enable "$u" || warn "skip $u (not installed)"
  done < "$REPO/packages/services-system.txt"
  # displaylink/spacenavd only matter with that hardware; harmless otherwise.
fi

# user units: the enable-symlinks ship in config/systemd/user; just reload
systemctl --user daemon-reload 2>/dev/null || true

# ---------------------------------------------------------------- checks
say "sanity checks"
if grep -rqs 'keep_aspect_ratio = "on"' "$CFG/hypr"; then
  warn 'keep_aspect_ratio = "on" found (breaks config); fixing to true'
  grep -rls 'keep_aspect_ratio = "on"' "$CFG/hypr" | xargs sed -i 's/keep_aspect_ratio = "on"/keep_aspect_ratio = true/'
fi
if command -v Hyprland >/dev/null; then
  Hyprland --verify-config && echo "Hyprland config OK" || warn "Hyprland --verify-config reported problems"
else
  warn "Hyprland not installed; skipped --verify-config"
fi

cat <<EOF

Done.$( [ -d "$BACKUP" ] && printf ' Previous files are in %s.' "$BACKUP" )
Next:
  * Edit ~/.config/hypr/UserConfigs/monitors.lua for this machine's outputs
    (the committed one is for two DisplayLink DVI-I monitors).
  * Reboot, pick Hyprland in SDDM.
EOF
