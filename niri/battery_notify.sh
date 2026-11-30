#!/bin/bash

# Automatically find the active battery directory
BAT_DIR=$(find /sys/class/power_supply/ -maxdepth 1 -name "BAT*" | head -n 1)

if [ -z "$BAT_DIR" ]; then
    notify-send -u critical "Battery Script Error" "No battery found on this system."
    exit 1
fi

while true; do
    if [ -f "$BAT_DIR/capacity" ] && [ -f "$BAT_DIR/status" ]; then
        battery_level=$(cat "$BAT_DIR/capacity")
        status=$(cat "$BAT_DIR/status")
        
        # Alert if battery is at or below 20% and currently discharging
        if [ "$battery_level" -le 20 ] && [ "$status" = "Discharging" ]; then
            notify-send -u critical "Battery Low" "Battery is at ${battery_level}%. Please plug in your charger."
            # Sleep for 5 minutes so it doesn't spam notifications continuously
            sleep 300
        fi
    fi
    
    # Check every 60 seconds
    sleep 60
done
