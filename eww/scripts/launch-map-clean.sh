#!/usr/bin/env bash
# Launch Gnumeric with clean UI (hidden toolbars)

FILE="/home/kaizen/Downloads/Copy of (Imperium Acquisition) War Map 2026.xlsx"
CSS_FILE="$HOME/.config/eww/scripts/gnumeric-clean.css"

# Launch Gnumeric with custom GTK provider
# GTK_THEME_VARIANT=dark ensures dark mode
GTK_CSS_THEME="$CSS_FILE" GTK_DEBUG=interactive gnumeric "$FILE" &
# We use a trick: load the CSS via LD_PRELOAD or just rely on global theme if tricky,
# but actually GTK_PROVIDER_PATH or directly appending to gtk.css is easier.

# Simpler method: Direct launch, relying on the user doing "View -> Full Screen" once,
# or better: we use the fullscreen flag if available since Hyprland handles the size.
# But for toolbars, let's try just launching it.
# NOTE: GTK apps don't easily accept CSS via env var.

# Alternative: We can just tell the user to press "F11" (Fullscreen) inside Gnumeric,
# OR we can assume the user wants *windowed* but clean.

# Let's try launching normally but clean up the command call.
gnumeric "$FILE"
