#!/usr/bin/env bash
set -euo pipefail

REPO="${1:-JeongTaesu/Custom-MCP}"

codex plugin marketplace add "$REPO" --ref main

if command -v open >/dev/null 2>&1; then
  open 'codex://plugins/install/kis-code-assistant-mcp?marketplace=kis-open-trading-local'
  open 'codex://plugins/install/kis-trading-mcp?marketplace=kis-open-trading-local'
elif command -v xdg-open >/dev/null 2>&1; then
  xdg-open 'codex://plugins/install/kis-code-assistant-mcp?marketplace=kis-open-trading-local' || true
  xdg-open 'codex://plugins/install/kis-trading-mcp?marketplace=kis-open-trading-local' || true
else
  echo "Open these links in Codex manually:"
  echo "codex://plugins/install/kis-code-assistant-mcp?marketplace=kis-open-trading-local"
  echo "codex://plugins/install/kis-trading-mcp?marketplace=kis-open-trading-local"
fi

echo "Marketplace added: $REPO"
