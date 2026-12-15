#!/bin/bash
# Installs a nightly (23:15) launchd job on macOS that runs local_sync.sh.
# Usage: WG_INBOX=~/Desktop/work-graph-inbox bash install_local_sync.sh [HH] [MM]
set -euo pipefail
HH="${1:-23}"; MM="${2:-15}"
VAULT="${WG_VAULT:-$HOME/work-graph}"
INBOX="${WG_INBOX:-$HOME/work-graph-inbox}"
SCRIPT="$VAULT/skill/scripts/local_sync.sh"
PLIST="$HOME/Library/LaunchAgents/com.workgraph.localsync.plist"
mkdir -p "$HOME/Library/LaunchAgents" "$INBOX"
cat > "$PLIST" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>Label</key><string>com.workgraph.localsync</string>
  <key>ProgramArguments</key><array><string>/bin/bash</string><string>$SCRIPT</string></array>
  <key>EnvironmentVariables</key><dict><key>WG_VAULT</key><string>$VAULT</string><key>WG_INBOX</key><string>$INBOX</string></dict>
  <key>StartCalendarInterval</key><dict><key>Hour</key><integer>$HH</integer><key>Minute</key><integer>$MM</integer></dict>
  <key>StandardOutPath</key><string>$INBOX/sync.log</string>
  <key>StandardErrorPath</key><string>$INBOX/sync.log</string>
</dict></plist>
PL
launchctl unload "$PLIST" 2>/dev/null || true
launchctl load "$PLIST"
echo "Installed: runs daily at $HH:$MM. Log: $INBOX/sync.log. Run now: bash $SCRIPT"
