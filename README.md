# Hyprland + Waybar — Engineered Desktop Setup

A clean, signal-driven Hyprland desktop with:
- Waybar (scripted, no polling)
- wallpaper-based dynamic theming
- systemd user automation
- integrated lockscreen (hyprlock)

Built with performance, clarity, and maintainability in mind.

---

## 🧠 Philosophy

- One source of truth for colors
- Scripts handle logic, CSS handles visuals
- No background daemons
- No unnecessary polling
- Everything version-controlled

This setup favors **engineering over ricing**.

---

## 🧩 Stack

- **WM**: Hyprland
- **Bar**: Waybar
- **Theming**: wallust
- **Terminal**: kitty
- **Notifications**: dunst
- **Lockscreen**: hyprlock
- **Init / automation**: systemd (user)
- **Fonts**: JetBrainsMono Nerd Font

---

## ✨ Features

- Scrollable workspaces
- Signal-based Waybar refresh
- CPU temperature, updates, VPN status
- Resume-safe auto refresh
- Wallpaper-driven color scheme
- Auto wallpaper rotation
- Themed lockscreen
- Low idle CPU usage

---

## 🖼 Screenshots

> Desktop  
> Waybar (idle & active states)  
> Lockscreen  

(See screenshots below)

---

## 🚀 Installation (high-level)

```bash
# clone bare dotfiles repo
git clone --bare <repo-url> ~/.dotfiles

# alias
alias dot="git --git-dir=$HOME/.dotfiles --work-tree=$HOME"

# checkout
dot checkout --force

