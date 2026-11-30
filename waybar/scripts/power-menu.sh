#!/usr/bin/env bash
choice=$(printf '%s\n' \
    '󰌾  Lock' \
    '󰤄  Suspend' \
    '󰜉  Reboot' \
    '󰐥  Shutdown' \
    '󰗼  Logout' |
    fuzzel --dmenu --prompt 'Power  ')

case "$choice" in
    '󰌾  Lock')
        hyprlock
        ;;
    '󰤄  Suspend')
        systemctl suspend
        ;;
    '󰜉  Reboot')
        systemctl reboot
        ;;
    '󰐥  Shutdown')
        systemctl poweroff
        ;;
    '󰗼  Logout')
        niri msg action quit
        ;;
esac
