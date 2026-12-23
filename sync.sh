#!/usr/bin/env bash
set -e

REPO_DIR="$HOME/gh/dotfiles"
mkdir -p "$REPO_DIR/.config"

# 1. Clean folders safe to copy whole
SAFE_DIRS=(
  dunst fastfetch neofetch i3 kitty mpv oomox
  polybar rofi wiki-tui wlogout wttr yt-x yt-dlp
  xdg-desktop-portal rmpc cava nitrogen
)

for dir in "${SAFE_DIRS[@]}"; do
  if [ -d "$HOME/.config/$dir" ]; then
    rm -rf "$REPO_DIR/.config/$dir"
    cp -r "$HOME/.config/$dir" "$REPO_DIR/.config/"
  fi
done

# 2. Selective copies for apps that store databases/sessions
mkdir -p "$REPO_DIR/.config/mpd"
cp -f "$HOME/.config/mpd/mpd.conf" "$REPO_DIR/.config/mpd/" 2>/dev/null || true

mkdir -p "$REPO_DIR/.config/ncmpcpp"
cp -f "$HOME/.config/ncmpcpp/config" "$HOME/.config/ncmpcpp/bindings" "$REPO_DIR/.config/ncmpcpp/" 2>/dev/null || true

mkdir -p "$REPO_DIR/.config/ranger"
cp -f "$HOME/.config/ranger/rc.conf" "$HOME/.config/ranger/rifle.conf" "$HOME/.config/ranger/scope.sh" "$REPO_DIR/.config/ranger/" 2>/dev/null || true

# 3. Export Arch package lists
pacman -Qqe >"$REPO_DIR/pkglist.txt"
pacman -Qqem >"$REPO_DIR/aurlist.txt"

echo "Dotfiles synced to $REPO_DIR!"
