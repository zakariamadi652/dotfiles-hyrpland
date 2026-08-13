#!/usr/bin/env bash
# ── Rofi Power Menu ──────────────────────────────────────────
# Matches waybar's dark teal / amber gold palette.
# Keybind: bind this to SUPER+X or similar in hyprland.
# ─────────────────────────────────────────────────────────────

# Options (using Nerd Font icons)
shutdown="󰐥  Shutdown"
reboot="󰜉  Reboot"
lock="󰌾  Lock"
logout="󰗽  Logout"
suspend="󰤄  Suspend"
hibernate="󰒲  Hibernate"

# Build menu
options="$lock\n$logout\n$suspend\n$hibernate\n$reboot\n$shutdown"

# Rofi theme (inline, matches waybar palette)
theme="
window {
    location: center;
    anchor: center;
    width: 280px;
    background-color: #0a1c26;
    border: 2px;
    border-color: rgba(232, 168, 76, 0.3);
    border-radius: 16px;
    padding: 20px;
}

mainbox {
    background-color: transparent;
    children: [ listview ];
}

listview {
    background-color: transparent;
    columns: 1;
    lines: 6;
    spacing: 8px;
    fixed-height: true;
    cycle: false;
}

element {
    padding: 12px 16px;
    border-radius: 10px;
    background-color: rgba(20, 46, 56, 0.7);
    text-color: #e8dcd0;
    cursor: pointer;
}

element selected {
    background-color: #e8a84c;
    text-color: #0a1c26;
}

element-text {
    background-color: transparent;
    text-color: inherit;
    font: \"JetBrainsMono Nerd Font 12\";
    horizontal-align: 0.0;
}
"

# Show menu
chosen=$(echo -e "$options" | rofi -dmenu -p "Power" -theme-str "$theme" -no-show-icons)

# Execute
case "$chosen" in
    "$shutdown")   systemctl poweroff ;;
    "$reboot")     systemctl reboot ;;
    "$lock")       hyprlock ;;
    "$logout")     hyprctl dispatch exit ;;
    "$suspend")    systemctl suspend ;;
    "$hibernate")  systemctl hibernate ;;
esac
