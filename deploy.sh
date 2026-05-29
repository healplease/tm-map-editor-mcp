#!/usr/bin/env bash
# deploy.sh — Copy the Openplanet plugin to the OpenplanetNext Plugins folder.
# Run from the repo root: ./deploy.sh
# Compatible with Git Bash / WSL on Windows.

set -e

PLUGIN_NAME="tm-map-editor-mcp"
PLUGIN_SRC="./plugin"

# Resolve destination: prefer USERPROFILE (Windows env in Git Bash), fall back to HOME
if [ -n "$USERPROFILE" ]; then
    DEST_BASE="$USERPROFILE"
else
    DEST_BASE="$HOME"
fi

PLUGIN_DEST="$DEST_BASE/OpenplanetNext/Plugins/$PLUGIN_NAME"

echo "Deploying '$PLUGIN_NAME' to:"
echo "  $PLUGIN_DEST"
echo ""

# Create destination directory if it doesn't exist
mkdir -p "$PLUGIN_DEST"

# Copy all plugin files, mirroring the source directory
cp -r "$PLUGIN_SRC/." "$PLUGIN_DEST/"

echo "Done!"
echo ""
echo "Next steps:"
echo "  1. Launch Trackmania 2020 (if not already running)"
echo "  2. Open the Map Editor"
echo "  3. Press F3 to open the Openplanet overlay"
echo "  4. Go to Developer -> Reload plugin  (or load '$PLUGIN_NAME' from the list)"
echo "  5. Check the Openplanet log for: '[MCP] Listening on 127.0.0.1:9000'"
