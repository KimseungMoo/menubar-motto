#!/usr/bin/env bash
set -euo pipefail

APP_NAME="MenubarMotto"
APP_BUNDLE="$HOME/Applications/${APP_NAME}.app"
PLIST_LABEL="com.local.menubar-motto"
LAUNCH_AGENT="$HOME/Library/LaunchAgents/${PLIST_LABEL}.plist"

launchctl bootout "gui/$(id -u)" "$LAUNCH_AGENT" 2>/dev/null || true
pkill -x "$APP_NAME" 2>/dev/null || true
rm -rf "$APP_BUNDLE" "$LAUNCH_AGENT"

echo "Uninstalled ${APP_NAME}."
