#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

mkdir -p /root/.paseo/worktrees /root/.gemini/config
cp "$ROOT_DIR/config/paseo.config.json" /root/.paseo/config.json
cp "$ROOT_DIR/mcp/agy_mcp_config.json" /root/.gemini/config/mcp_config.json
cp "$ROOT_DIR/systemd/paseo.service" /etc/systemd/system/paseo.service

systemctl daemon-reload
if systemctl is-active --quiet paseo.service; then
  set -a
  [ -f /etc/paseo.env ] && . /etc/paseo.env
  set +a
  paseo reload
fi
