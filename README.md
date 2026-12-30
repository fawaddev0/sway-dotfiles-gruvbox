# Sway · Gruvbox Dark Hard

A Debian 13 desktop with 2 px borders, a compact top bar and JetBrainsMono Nerd Font Mono. The focused window has a sand border (`#D5B68A`), even when it is the only window. The visual reference is [Easy on the eyes](https://www.reddit.com/r/unixporn/comments/1nx37v5/).

The **Sway** login session reads `~/.config/sway/config`. GNOME remains available. The installer never changes the display manager, logs anyone out or reloads a running session.

## Screenshots
![Desktop](screenshots/s2.png)

![Menu](screenshots/s1.png)

## Shortcuts

Super is the Windows key. **Super + /** opens a searchable shortcut guide. Right-clicking the Debian icon also opens it.

| Keys | Action |
| --- | --- |
| Super + Enter / D / B | Alacritty / Wofi / browser |
| Super + E / Shift + Super + E | Thunar / Ranger |
| Super + N / T | Neovim / attach to the main tmux session |
| Super + Shift + N | Notifications |
| Super + 1…0 | Switch among ten workspaces. Add Shift to move the window. |
| Super + Tab | Previous workspace |
| Super + H J K L or arrows | Focus a window. Add Shift to move it. |
| Super + G / V | Split horizontally / vertically |
| Super + W / S / Z | Tabbed / stacked / split layout |
| Super + F / Shift + Super + Space | Fullscreen / floating |
| Super + R | Resize with arrows or H J K L. Escape finishes. |
| Super + minus | Show scratchpad. Add Shift to send a window there. |
| Super + Shift + Q / C | Close focused window / reload Sway |
| Print / Shift + Print | Capture desktop / region to Pictures/Screenshots and clipboard |
| Super + Ctrl + L | Lock |
| Super + Escape | Lock, suspend or confirm logout, restart or shutdown |

Waybar shows five persistent workspaces, additional active ones and a 12-hour clock. The NetworkManager tray icon opens the graphical Wi-Fi menu. Click the eye to keep the screen awake, audio to mute or the bell to open notifications. Right-click the bell for quiet mode. Scroll over audio or brightness to adjust it. Swayidle locks after 10 minutes and powers down displays after 15 minutes of uninterrupted idle time.

The brightness keys and Waybar scroll adjust `intel_backlight` in 5% steps between 10% and 100%. Waybar reads `BAT0` and `AC` every two seconds. A lightning bolt indicates charging and a plug indicates connected power while charging is paused.

## App controls

- **Neovim** uses Space as leader. Space then W saves, Q quits, E browses files, F starts file search and H clears highlighting. Shift + H/L switches buffers. The colorscheme needs no plugin downloads.
- **tmux** keeps Ctrl + A as prefix. Follow with `|` or `-` to split, H/J/K/L to move, C for a new window, O for Thunar or R to reload. Lowercase letters apply unless Shift is specified. Vi copy mode uses V to select and Y to copy to Wayland.
- **Ranger** uses H/J/K/L to navigate, uppercase E to edit, Ctrl + T for Thunar, Ctrl + A for Alacritty and `g.` for these dotfiles. Deletion prompts are enabled.
- **Thunar** includes Open Alacritty Here and Edit in Neovim in its context menu. Sway launches Thunar with a private GTK theme. GNOME's GTK settings and the existing XFCE preferences remain intact.

## Layout

| Path | Purpose |
| --- | --- |
| `sway/config.d/` | Numbered files for appearance, input, apps, windows, workspaces, media and session startup |
| `scripts/run` | Sway app environment, notification service, network tray, authentication agent and idle handling |
| `scripts/` | Session menu, screenshot capture, shortcuts and application wrappers |
| `themes/gruvbox/colors.css` | Shared GTK colors for Waybar, SwayNC and Thunar. Wofi uses explicit colors in `wofi/style.css`. |
| `waybar/`, `wofi/`, `swaync/`, `swaylock/` | Panel, launcher, notifications and lock screen |
| `alacritty/`, `nvim/`, `ranger/`, `tmux/` | Terminal tools with native theme settings |
| `thunar/` | GTK 3 theme and custom actions |
| `wallpapers/` | Active `8888-sage.png`, warm `8888-gruvbox.png`, original `8888.jpg` and alternate Last Light artwork |

## Installation and recovery

This checkout is live through symlinks. Keep it at its installed location. `./install.sh` links the files and moves conflicting destinations into a dated directory under `~/.local/state/sway-desktop/backups/`, preserving relative paths. It links only the tmux configuration file so existing plugins stay in place. Global Neovim, Ranger, tmux and Thunar action files apply in other sessions too.

On this Debian host, `./install.sh --tools` also installs Alacritty, swayidle, swaylock, playerctl and the MATE authentication agent under `~/.local/share/sway-desktop/usr` when missing system-wide. Downloads use HTTPS and the SHA-256 digests from the local Debian APT index. This is a user-local installation. APT does not update those private copies. The locker uses the host's default PAM policy when no system swaylock policy exists.

The helper assumes the existing Debian desktop packages and libraries. It is not a full Debian bootstrap. The setup uses Sway, swaybg, Waybar, Wofi, SwayNC, NetworkManager, nm-applet, PipeWire with WirePlumber, brightnessctl, grim, slurp, wl-clipboard, libnotify, xdg-user-dirs, the wlroots portal, Xwayland, Thunar, Ranger, Neovim, tmux, ncurses-term and JetBrainsMono Nerd Font Mono.

For recovery, move the relevant symlink aside and restore the corresponding file from the dated backup. Removing the Sway config link returns Sway to Debian's defaults. No system session files were edited.
