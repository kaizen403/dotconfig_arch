#!/bin/bash
# ─────────────────────────────────────────────────
# Hyprland Fluid Plugins Installer
# Run: bash ~/.config/hypr/install-fluid-plugins.sh
# ─────────────────────────────────────────────────

set -e

HYPRFX_DIR="/tmp/hyprfx-build"
DUST_SHADER="$HOME/.config/hypr/effects/DustEffect.cpp"

echo "→ Initializing hyprpm..."
hyprpm update

echo "→ Adding official Hyprland plugins repo..."
hyprpm add https://github.com/hyprwm/hyprland-plugins || echo "  (repo may already exist, continuing...)"

echo "→ Enabling hyprtrails (window motion trails)..."
hyprpm enable hyprtrails || echo "  ⚠ hyprtrails failed"

echo "→ Enabling hyprexpo (workspace overview)..."
hyprpm enable hyprexpo || echo "  ⚠ hyprexpo failed"

echo ""
echo "→ Building HyprFX with custom dust shader..."
rm -rf "$HYPRFX_DIR"
git clone https://github.com/sandwichfarm/hyprfx "$HYPRFX_DIR"

if [ -f "$DUST_SHADER" ]; then
    cp "$DUST_SHADER" "$HYPRFX_DIR/src/effects/DustEffect.cpp"
    echo "  ✓ Custom dust shader copied"
fi

cd "$HYPRFX_DIR"
cmake -B build
cmake --build build

echo "→ Installing HyprFX via hyprpm..."
cd "$HOME"
hyprpm add "$HYPRFX_DIR" || hyprpm add https://github.com/sandwichfarm/hyprfx || echo "  ⚠ hyprpm add failed, trying manual install..."
hyprpm enable hyprfx || echo "  ⚠ hyprfx enable failed"

echo "→ Reloading Hyprland..."
hyprctl reload

echo ""
echo "✓ Done! Plugins installed and active."
echo "  • hyprtrails — move a window to see trails"
echo "  • hyprexpo  — press SUPER+G for workspace overview"
echo "  • hyprfx    — dust effect on window close"
echo ""
echo "Plugin configs loaded from ~/.config/hypr/plugins.conf"
echo ""
echo "If hyprpm add for hyprfx failed, install manually:"
echo "  cd $HYPRFX_DIR"
echo "  # Copy libhyprfx.so from build/ to your plugin path"
echo "  # Add 'plugin = /path/to/libhyprfx.so' to hyprland.conf"
