#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/config.env"
PORT="${1:-}"
if [[ -z "$PORT" ]]; then
  echo "Usage: ./open_dashboard.sh /dev/cu.usbserial-XXXX"
  echo "Available ports:"
  "$DIR/list_ports.sh"
  exit 1
fi
if [[ ! -d "$REPO_DIR" ]]; then
  echo "REPO_DIR does not exist: $REPO_DIR"
  exit 1
fi
DASHBOARD_DIR="$REPO_DIR/telemetry/dashboard"
SCRIPT="$DIR/can_dashboard_gui_mac.py"
if [[ ! -f "$SCRIPT" ]]; then
  SCRIPT="$DASHBOARD_DIR/can_dashboard_gui.py"
fi
export SDM_DASHBOARD_DIR="$DASHBOARD_DIR"
"$PYTHON_BIN" "$SCRIPT" --port "$PORT"