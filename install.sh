#!/bin/bash
# Link the checkout into XDG locations. Existing files are moved, never discarded.
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")" && pwd -P)
config="$HOME/.config"
data="$HOME/.local/share"
backup="${XDG_STATE_HOME:-$HOME/.local/state}/sway-desktop/backups/$(date +%Y%m%d-%H%M%S)-$$"
umask 077

link() {
    local source="$root/$1" dest="$2" previous="$backup/${2#"$HOME"/}"
    if [[ -L "$dest" && "$(readlink "$dest")" == "$source" ]]; then return; fi
    if [[ -e "$dest" || -L "$dest" ]]; then
        mkdir -p -- "$(dirname "$previous")"
        mv -- "$dest" "$previous"
        printf 'Saved previous %s in %s\n' "$dest" "$previous"
    fi
    mkdir -p -- "$(dirname "$dest")"
    ln -sT -- "$source" "$dest"
    printf 'Linked %s\n' "$dest"
}
if [[ ${1:-} == --tools ]]; then "$root/scripts/debian-tools"; fi
link . "$config/sway-desktop"
for app in waybar wofi alacritty nvim ranger swaync swaylock; do
    link "$app" "$config/$app"
done
link thunar/GruvboxHard "$data/themes/GruvboxHard"
link thunar/uca.xml "$config/Thunar/uca.xml"
link tmux/tmux.conf "$config/tmux/tmux.conf"
link sway "$config/sway"
