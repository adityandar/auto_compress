#!/bin/bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
PLIST_SRC="$PROJECT_DIR/launchd/com.user.compress-screen-recording.plist"
PLIST_DEST="$HOME/Library/LaunchAgents/com.user.compress-screen-recording.plist"

action="${1:-install}"

install() {
    mkdir -p "$PROJECT_DIR/logs" "$HOME/Library/LaunchAgents"

    sed "s|__PROJECT_DIR__|$PROJECT_DIR|g" "$PLIST_SRC" > "$PLIST_DEST"
    chmod 644 "$PLIST_DEST"

    launchctl load "$PLIST_DEST" 2>/dev/null || launchctl load "$PLIST_DEST"
    echo "✓ Installed. Logs: $PROJECT_DIR/logs/"
    launchctl list | grep compress-screen-recording
}

uninstall() {
    if [ -f "$PLIST_DEST" ]; then
        launchctl unload "$PLIST_DEST" 2>/dev/null || true
        rm "$PLIST_DEST"
    fi
    echo "✓ Uninstalled"
}

case "$action" in
    install) install ;;
    uninstall) uninstall ;;
    *) echo "Usage: $0 [install|uninstall]"; exit 1 ;;
esac
