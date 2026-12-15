#!/bin/bash
# Work Graph — local sync (macOS/Linux). Zero LLM tokens.
# Copies Claude Code sessions + any Claude/Cowork export zips from the inbox into the
# graph repo as redacted, queued source files, then pushes. Scheduled cloud runs do the rest.
set -euo pipefail
VAULT="${WG_VAULT:-$HOME/work-graph}"
INBOX="${WG_INBOX:-$HOME/work-graph-inbox}"
export PATH="/usr/local/bin:/opt/homebrew/bin:/usr/bin:/bin:$PATH"
mkdir -p "$INBOX/claude-code" "$INBOX/done"
cd "$VAULT"
git pull -q --rebase || true
WG="python3 skill/scripts/wg.py"
if [ -d "$HOME/.claude/projects" ]; then
  rsync -a --include='*/' --include='*.jsonl' --exclude='*' "$HOME/.claude/projects/" "$INBOX/claude-code/"
fi
$WG ingest-claude-code . "$INBOX/claude-code"
shopt -s nullglob
for z in "$INBOX"/*.zip; do
  origin="claude-chat"; case "$(basename "$z" | tr 'A-Z' 'a-z')" in *cowork*) origin="cowork";; esac
  $WG ingest-export . "$z" --origin "$origin"
  mv "$z" "$INBOX/done/"
  date -u +%FT%TZ > _state/export_ingested
done
$WG lint . >/dev/null
git add -A
if ! git diff --cached --quiet; then
  git commit -qm "local sync $(date +%F): $($WG queue . -n 0 | head -1)"
  git push -q || { git pull -q --rebase && git push -q; }
fi
echo "work-graph local sync done: $($WG queue . -n 0 | head -1)"
