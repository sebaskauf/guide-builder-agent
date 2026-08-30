#!/usr/bin/env bash
# Installiert den Guide-Builder-Agent für Claude Code.
# Nicht-destruktiv: bestehende Dateien werden vorher mit Timestamp gesichert.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
AGENT_FILE="$HOME/.claude/agents/guide-builder.md"
TS="$(date +%Y%m%d-%H%M%S)"

backup() {
  if [ -e "$1" ]; then
    mv "$1" "$1.bak-$TS"
    echo "  Backup: $1.bak-$TS"
  fi
}

echo "==> Guide-Builder-Agent installieren"

mkdir -p "$(dirname "$AGENT_FILE")"
backup "$AGENT_FILE"
cp "$REPO_DIR/agent/guide-builder.md" "$AGENT_FILE"
echo "✓ Agent: $AGENT_FILE"

echo ""
echo "==> n8n-Workflows (liegen im Repo unter workflows/):"
echo "  · workflows/dm-automation.json     Instagram Comment-to-DM Automation (in n8n importieren)"
echo "  · workflows/lead-empfaenger.json   Lead-Empfänger für die Guide-Page-Formulare"
echo ""
echo "==> Fertig. Nächste Schritte:"
echo "  1. Das Setup-Interview läuft direkt in dieser Claude-Session weiter (siehe SETUP-PROMPT.md)"
echo "  2. Danach Claude Code neu starten, damit der Agent geladen wird"
echo "  3. Ab dann: 'Bau die Guide-Page zu diesem Skript: ...'"
