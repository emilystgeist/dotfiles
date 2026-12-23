# 🌲 Arch + i3wm Dotfiles

Personal configuration files for my **Arch Linux** + **i3wm** setup, styled around the **Srcery** color palette.

<p align="center">
  <img src="assets/desktop.png" alt="Desktop Overview" width="100%">
</p>

<p align="center">
  <img src="assets/rofi.png" alt="Rofi Launcher" width="38%">
  <img src="assets/music.png" alt="rmpc & Terminal" width="59%">
</p>

---

## 🛠️ Setup Overview

| Component | Tool |
| :--- | :--- |
| **OS** | Arch Linux |
| **Window Manager** | i3wm (`i3-gaps`) |
| **Status Bar** | Polybar |
| **App Launcher** | Rofi |
| **Terminal** | Kitty |
| **Notifications** | Dunst |
| **Editor** | Neovim |
| **Music Player** | MPD + `rmpc` / `ncmpcpp` |
| **Media & Tools** | `mpv`, `yt-dlp`, `yt-x`, `ranger`, `wiki-tui` |
| **Theme & Power** | Oomox (Srcery), `wlogout` |

---

## 📂 Repository Structure

* `.config/` — Application configuration directories (`i3`, `polybar`, `rofi`, `kitty`, `dunst`, `rmpc`, etc.)
* `assets/` — Desktop screenshots
* `pkglist.txt` & `aurlist.txt` — Exported official and AUR package lists
* `sync.sh` — Helper script to copy updated configs from `~/.config` into this repository

---

## 🚀 Usage

> **Note:** These configs are tailored to my local setup. Review paths (such as wallpaper or script locations) before copying directly into `~/.config/`.

1. **Clone the repository:**
   ```bash
   git clone https://github.com
   cd dotfiles
   ```
2. **Install packages (optional):**
   ```bash
   sudo pacman -S --needed - < pkglist.txt
   ```
3. **Copy desired configs:**
   ```bash
   cp -r .config/i3 .config/polybar .config/rofi ~/.config/
   ```

