#!/usr/bin/env bash
# Refresh this repo from the live system (live -> repo). Review with `git diff` afterwards.
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"
source "$REPO/lib.sh"
mapfile -t FILTERS < <(rsync_filters)

echo ":: ~/.config -> config/"
rsync -a --delete --delete-excluded "${FILTERS[@]}" "$HOME/.config/" "$REPO/config/"

echo ":: themes, wallpaper, shell"
mkdir -p "$REPO/home" "$REPO/wallpapers" "$REPO/system/sddm" "$REPO/packages"
rsync -a --delete "$HOME/.themes/" "$REPO/home/.themes/"
cp -f "$HOME/Pictures/wallpapers/$WALLPAPER" "$REPO/wallpapers/"
cp -f "$HOME/.zshrc" "$REPO/home/.zshrc"

echo ":: SDDM"
rsync -a --delete --exclude=.git /usr/share/sddm/themes/simple-sddm-2/ "$REPO/system/sddm/simple-sddm-2/"
cp -f /etc/sddm.conf.d/theme.conf.user "$REPO/system/sddm/theme.conf.user"

echo ":: package lists"
pacman -Qqen | grep -v -- '-debug$' > "$REPO/packages/pacman.txt"
pacman -Qqem | grep -v -- '-debug$' > "$REPO/packages/aur.txt"

echo ":: services"
systemctl list-unit-files --state=enabled --no-legend --type=service \
  | awk '{print $1}' | grep -vE '^(snap|getty@)' > "$REPO/packages/services-system.txt"
systemctl --user list-unit-files --state=enabled --no-legend \
  | awk '{print $1}' > "$REPO/packages/services-user.txt"

echo "done. Review: git -C '$REPO' status"
