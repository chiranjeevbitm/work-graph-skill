#!/bin/bash
# Installs a nightly (23:15) launchd job on macOS that runs local_sync.sh.
# Usage: bash install_local_sync.sh [HH] [MM]
set -euo pipefail
HH="${1:-23}"; MM="${2:-15}"
VAULT="${WG_VAULT:-$HOME/work-graph}"
SCRIPT="$VAULT/skill/scripts/local_sync.sh"
PLIST="$HOME/Library/LaunchAgents/com.workgraph.localsync.plist"
mkdir -p "$HOME/Library/LaunchAgents" "$HOME/work-graph-inbox"
cat > "$PLIST" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>Label</key><string>com.workgraph.localsync</string>
  <key>ProgramArguments</key><array><string>/bin/bash</string><string>$SCRIPT</string></array>
  <key>StartCalendarInterval</key><dict><key>Hour</key><integer>$HH</integer><key>Minute</key><integer>$MM</integer></dict>
  <key>StandardOutPath</key><string>$HOME/work-graph-inbox/sync.log</string>
  <key>StandardErrorPath</key><string>$HOME/work-graph-inbox/sync.log</string>
</dict></plist>
PL
launchctl unload "$PLIST" 2>/dev/null || true
launchctl load "$PLIST"
echo "Installed: runs daily at $HH:$MM. Log: ~/work-graph-inbox/sync.log. Run now: bash $SCRIPT"
