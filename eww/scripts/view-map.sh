#!/usr/bin/env bash
# Convert XLSX to PDF and view cleanly

# Source user environment to ensure we can launch GUI apps
if [ -r "$HOME/.bashrc" ]; then . "$HOME/.bashrc"; fi

XLSX_FILE="/home/kaizen/Downloads/Copy of (Imperium Acquisition) War Map 2026.xlsx"
PDF_FILE="/tmp/war_map_view.pdf"
LOG_FILE="/tmp/war_map_debug.log"

echo "Starting conversion..." > "$LOG_FILE"

# Convert if PDF doesn't exist or if XLSX is newer
if [ ! -f "$PDF_FILE" ] || [ "$XLSX_FILE" -nt "$PDF_FILE" ]; then
    notify-send "War Map" "Converting map..." -u low
    ssconvert "$XLSX_FILE" "$PDF_FILE" >> "$LOG_FILE" 2>&1
fi

if [ -f "$PDF_FILE" ]; then
    echo "Opening Zathura..." >> "$LOG_FILE"
    
    # Try different launch methods
    # Method 1: Direct launch with setsid to detach
    setsid zathura "$PDF_FILE" --title="War Map 2026" --mode=best-fit >> "$LOG_FILE" 2>&1 &
    
    # Fallback/alternative: Hyprland dispatch
    # hyprctl dispatch exec -- zathura "$PDF_FILE" --title="War Map 2026" --mode=best-fit
else
    echo "Conversion failed!" >> "$LOG_FILE"
    notify-send "War Map" "Failed to load map" -u critical
fi
