#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

jq empty "$ROOT_DIR/config/paseo.config.json"
jq empty "$ROOT_DIR/mcp/agy_mcp_config.json"
jq empty /root/.paseo/config.json
jq empty /root/.gemini/config/mcp_config.json

systemctl is-active --quiet paseo.service
curl -fsS http://127.0.0.1:6767/api/health >/dev/null
curl -fsSI -H "Host: paseo.lickjai.date" http://127.0.0.1:6767/ >/dev/null
/root/.local/bin/agy mcp list | grep -q "pi_search"

echo "All Paseo + Antigravity + pi_search checks passed."
