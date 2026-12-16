#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
APP_NAME="MenubarMotto"
APP_BUNDLE="$HOME/Applications/${APP_NAME}.app"
BIN_DIR="${APP_BUNDLE}/Contents/MacOS"
BIN_PATH="${BIN_DIR}/${APP_NAME}"
PLIST_LABEL="com.local.menubar-motto"
LAUNCH_AGENT="$HOME/Library/LaunchAgents/${PLIST_LABEL}.plist"

mkdir -p "$BIN_DIR" "$HOME/Library/LaunchAgents"

echo "Building ${APP_NAME}..."
swiftc -O \
  "${SCRIPT_DIR}/Sources/AppSettings.swift" \
  "${SCRIPT_DIR}/Sources/SettingsView.swift" \
  "${SCRIPT_DIR}/Sources/main.swift" \
  -o "$BIN_PATH" \
  -framework Cocoa \
  -framework SwiftUI \
  -framework Combine

cat > "${APP_BUNDLE}/Contents/Info.plist" << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleExecutable</key>
    <string>MenubarMotto</string>
    <key>CFBundleIdentifier</key>
    <string>com.local.menubar-motto</string>
    <key>CFBundleName</key>
    <string>MenubarMotto</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>1.1</string>
    <key>LSUIElement</key>
    <true/>
</dict>
</plist>
EOF

cat > "$LAUNCH_AGENT" << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>${PLIST_LABEL}</string>
    <key>ProgramArguments</key>
    <array>
        <string>${BIN_PATH}</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <false/>
</dict>
</plist>
EOF

launchctl bootout "gui/$(id -u)" "$LAUNCH_AGENT" 2>/dev/null || true
pkill -x "$APP_NAME" 2>/dev/null || true
sleep 0.3
launchctl bootstrap "gui/$(id -u)" "$LAUNCH_AGENT"

echo "Installed and started ${APP_NAME} at ${APP_BUNDLE}"
